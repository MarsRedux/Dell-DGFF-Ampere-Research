# SPDX-License-Identifier: MIT
# Dell DGFF Ampere Research
# Hardware Discovery Utility v0.1.0
#
# Purpose: Collect comparable PCIe and GPU hardware observations.
# No installation, firmware changes, or automatic publication.

& {
    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $false

    function Read-Property {
        param(
            [string]$Instance,
            [string]$Key
        )

        try {
            (Get-PnpDeviceProperty `
                -InstanceId $Instance `
                -KeyName $Key `
                -ErrorAction Stop).Data
        }
        catch {
            $null
        }
    }

    function Show-Section([string]$Name) {
        Write-Host "`n--- $Name ---" -ForegroundColor Cyan
    }

    function Show-PCI {
        param(
            [string]$Instance,
            [string]$Role
        )

        Show-Section $Role

        $Device = Get-PnpDevice `
            -InstanceId $Instance `
            -ErrorAction Stop

        Write-Host "Name: $($Device.FriendlyName)"
        Write-Host "Class: $($Device.Class)"
        Write-Host "Status: $($Device.Status)"

        $HardwareIDs = @(
            Read-Property $Instance `
                'DEVPKEY_Device_HardwareIds'
        )

        foreach ($ID in $HardwareIDs) {
            if ($ID -match '^PCI\\VEN_[0-9A-F]{4}&DEV_[0-9A-F]{4}(?:&SUBSYS_[0-9A-F]{8})?(?:&REV_[0-9A-F]{2})?(?:&CC_[0-9A-F]{4,6})?$') {
                Write-Host "HardwareID: $ID"
            }
        }

        $Properties = [ordered]@{
            BusNumber =
                'DEVPKEY_Device_BusNumber'
            DeviceAddress =
                'DEVPKEY_Device_Address'
            CurrentLinkSpeed =
                'DEVPKEY_PciDevice_CurrentLinkSpeed'
            CurrentLinkWidth =
                'DEVPKEY_PciDevice_CurrentLinkWidth'
            MaximumLinkSpeed =
                'DEVPKEY_PciDevice_MaxLinkSpeed'
            MaximumLinkWidth =
                'DEVPKEY_PciDevice_MaxLinkWidth'
        }

        foreach ($Entry in $Properties.GetEnumerator()) {
            $Value = Read-Property $Instance $Entry.Value

            if ($null -eq $Value) {
                $Value = 'UNAVAILABLE'
            }
            elseif ("$Value" -notmatch '^\d+$') {
                $Value = 'UNEXPECTED FORMAT'
            }

            Write-Host "$($Entry.Key): $Value"
        }

        $Bus = Read-Property $Instance `
            'DEVPKEY_Device_BusNumber'

        $Address = Read-Property $Instance `
            'DEVPKEY_Device_Address'

        if (
            $null -ne $Bus -and
            $null -ne $Address
        ) {
            $DeviceNumber = [uint32]$Address -shr 16
            $FunctionNumber = [uint32]$Address -band 65535

            Write-Host (
                'Decoded BDF: {0:X2}:{1:X2}.{2}' -f
                [uint32]$Bus,
                $DeviceNumber,
                $FunctionNumber
            )
        }
    }

    Write-Host "`n===== DGFF DISCOVERY BEGIN =====" `
        -ForegroundColor Green

    Write-Host 'Utility version: 0.1.0'
    Write-Host 'Mode: Non-invasive hardware discovery'
    Write-Host 'Manual privacy review required before publication.'

    try {
        Show-Section 'REFERENCE PLATFORM'

        $System = Get-CimInstance Win32_ComputerSystem
        $Board = Get-CimInstance Win32_BaseBoard
        $BIOS = Get-CimInstance Win32_BIOS
        $CPU = Get-CimInstance Win32_Processor

        if (
            $System.Manufacturer -notmatch '^Dell' -or
            $System.Model -notmatch '^Precision'
        ) {
            throw 'Unsupported reference platform'
        }

        Write-Host "Manufacturer: $($System.Manufacturer)"
        Write-Host "Model: $($System.Model)"
        Write-Host "Motherboard: $($Board.Product)"
        Write-Host "Board revision: $($Board.Version)"
        Write-Host "BIOS version: $($BIOS.SMBIOSBIOSVersion)"
        Write-Host "Processor: $($CPU.Name -join '; ')"

        $DisplayDevices = @(
            Get-PnpDevice -PresentOnly -Class Display |
            Where-Object {
                $_.InstanceId -match '^PCI\\'
            }
        )

        foreach ($Display in $DisplayDevices) {
            Show-PCI $Display.InstanceId 'DISPLAY ADAPTER'
        }

        $NvidiaGPU = @(
            $DisplayDevices |
            Where-Object {
                $_.InstanceId -match '^PCI\\VEN_10DE&'
            }
        )

        if ($NvidiaGPU.Count -ne 1) {
            throw 'Expected exactly one NVIDIA display adapter'
        }

        $GPUId = $NvidiaGPU[0].InstanceId

        $Parent = Read-Property $GPUId `
            'DEVPKEY_Device_Parent'

        if ($Parent -and $Parent -match '^PCI\\') {
            Show-PCI $Parent 'UPSTREAM PCIe CONTROLLER'
        }
        else {
            Write-Host 'Upstream PCI controller unavailable.'
        }

        $GPUBus = Read-Property $GPUId `
            'DEVPKEY_Device_BusNumber'

        $GPUAddress = Read-Property $GPUId `
            'DEVPKEY_Device_Address'

        $FunctionCount = 1

        if (
            $Parent -and
            $null -ne $GPUBus -and
            $null -ne $GPUAddress
        ) {
            $NvidiaDevices = @(
                Get-PnpDevice -PresentOnly |
                Where-Object {
                    $_.InstanceId -match '^PCI\\VEN_10DE&'
                }
            )

            foreach ($Device in $NvidiaDevices) {
                if ($Device.InstanceId -eq $GPUId) {
                    continue
                }

                $DeviceParent = Read-Property `
                    $Device.InstanceId `
                    'DEVPKEY_Device_Parent'

                $Bus = Read-Property `
                    $Device.InstanceId `
                    'DEVPKEY_Device_BusNumber'

                $Address = Read-Property `
                    $Device.InstanceId `
                    'DEVPKEY_Device_Address'

                if (
                    $DeviceParent -eq $Parent -and
                    $null -ne $Bus -and
                    $null -ne $Address -and
                    $Bus -eq $GPUBus -and
                    ([uint32]$Address -shr 16) -eq
                    ([uint32]$GPUAddress -shr 16)
                ) {
                    $FunctionCount++

                    Show-PCI $Device.InstanceId `
                        'ASSOCIATED NVIDIA PCI FUNCTION'
                }
            }
        }

        Show-Section 'NVIDIA MANAGEMENT INTERFACE'

        $SMI = Join-Path $env:WINDIR `
            'System32\nvidia-smi.exe'

        if (-not (Test-Path -LiteralPath $SMI)) {
            $SMI = Join-Path $env:ProgramFiles `
                'NVIDIA Corporation\NVSMI\nvidia-smi.exe'
        }

        if (-not (Test-Path -LiteralPath $SMI)) {
            throw 'NVIDIA management interface unavailable'
        }

        $Buses = @(
            & $SMI '--query-gpu=pci.bus_id' `
                '--format=csv,noheader' 2>$null
        )

        if ($LASTEXITCODE -ne 0 -or $Buses.Count -ne 1) {
            throw 'NVIDIA target could not be uniquely identified'
        }

        $Target = "$($Buses[0])".Trim()

        if ($Target -notmatch '^[0-9A-F]{4,8}:[0-9A-F]{2}:[0-9A-F]{2}\.[0-7]$') {
            throw 'Unexpected PCI address format'
        }

        if (
            $null -eq $GPUBus -or
            $null -eq $GPUAddress
        ) {
            throw 'Windows PCI address unavailable'
        }

        $ExpectedBDF = '{0:X2}:{1:X2}.{2}' -f `
            [uint32]$GPUBus,
            ([uint32]$GPUAddress -shr 16),
            ([uint32]$GPUAddress -band 65535)

        if (-not $Target.EndsWith(
                ":$ExpectedBDF",
                [StringComparison]::OrdinalIgnoreCase
            )) {
            throw 'NVIDIA and Windows PCI addresses disagree'
        }

        Write-Host 'PCI target cross-check: PASS'

        $Fields = @(
            'name'
            'driver_version'
            'vbios_version'
            'pci.bus_id'
            'pci.device_id'
            'pci.sub_device_id'
            'pcie.link.gen.current'
            'pcie.link.gen.max'
            'pcie.link.width.current'
            'pcie.link.width.max'
            'memory.total'
            'power.limit'
            'power.default_limit'
            'power.min_limit'
            'power.max_limit'
            'power.draw'
            'temperature.gpu'
            'pstate'
            'display_active'
            'driver_model.current'
            'compute_mode'
            'clocks.max.graphics'
            'clocks.max.memory'
        )

        $Success = 0
        $Unavailable = 0

        foreach ($Field in $Fields) {
            $Result = @(
                & $SMI "--id=$Target" `
                    "--query-gpu=$Field" `
                    '--format=csv,noheader' 2>$null
            )

            $Code = $LASTEXITCODE
            $Value = ($Result -join '; ').Trim()

            if (
                $Code -eq 0 -and
                $Value -and
                $Value -notmatch 'N/A|Not Supported|deprecated|Not Available'
            ) {
                Write-Host (
                    '{0,-30}: {1}' -f $Field, $Value
                )
                $Success++
            }
            else {
                Write-Host (
                    '{0,-30}: UNAVAILABLE' -f $Field
                )
                $Unavailable++
            }
        }

        Show-Section 'DISCOVERY SUMMARY'

        Write-Host "Associated NVIDIA functions: $FunctionCount"
        Write-Host "NVIDIA fields returned: $Success"
        Write-Host "NVIDIA fields unavailable: $Unavailable"
        Write-Host 'Raw device instance identifiers printed: NO'
        Write-Host 'Explicit network requests: NO'
        Write-Host 'System configuration changes: NO'
        Write-Host 'Firmware modifications: NO'
        Write-Host 'Automatic publication: NO'

        if ($Success -eq $Fields.Count) {
            Write-Host 'DGFF-03A: COLLECTION COMPLETE' `
                -ForegroundColor Green
        }
        elseif ($Success -gt 0) {
            Write-Host 'DGFF-03A: PARTIAL COLLECTION' `
                -ForegroundColor Yellow
        }
        else {
            Write-Host 'DGFF-03A: HOLD' `
                -ForegroundColor Red
        }
    }
    catch {
        Write-Host 'DGFF-03A: HOLD - Discovery incomplete' `
            -ForegroundColor Yellow
    }
    finally {
        Write-Host "`n===== DGFF DISCOVERY END =====" `
            -ForegroundColor Green
    }
}
