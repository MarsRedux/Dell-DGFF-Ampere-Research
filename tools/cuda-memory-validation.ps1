# SPDX-License-Identifier: MIT
# Dell DGFF Ampere Research
# CUDA memory validation - reference implementation v0.1.0
# Evidence: DGFF-01C1; tested on Precision 7760 / RTX A4000 Laptop GPU.
# Fixed reference target 0000:01:00.0; other hardware not qualified.
# Requires Windows, PowerShell 7, native 64-bit Python and NVIDIA driver.
# Review code and output before sharing; no automatic publication.

& {
    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $false

    Write-Host "`n===== DGFF-01C1 BEGIN =====" -ForegroundColor Green
    Write-Host 'Mode: Bounded CUDA functional validation'
    Write-Host 'Publication: Pending manual privacy review'

    try {
        $Platform = Get-CimInstance Win32_ComputerSystem

        if ($Platform.Model -notmatch 'Precision 7760') {
            throw 'Unexpected platform'
        }

        $Python = Get-Command python.exe `
            -CommandType Application `
            -ErrorAction SilentlyContinue |
            Where-Object {
                $_.Source -notmatch '\\WindowsApps\\'
            } |
            Select-Object -First 1

        if (-not $Python) {
            throw 'Existing native Python interpreter unavailable'
        }

        $Driver = Join-Path $env:WINDIR 'System32\nvcuda.dll'

        if (-not (Test-Path -LiteralPath $Driver -PathType Leaf)) {
            throw 'NVIDIA CUDA driver DLL unavailable'
        }

        Write-Host "`n--- PRE-TEST NVIDIA STATE ---" `
            -ForegroundColor Cyan

        $SMI = Get-Command nvidia-smi.exe `
            -CommandType Application `
            -ErrorAction SilentlyContinue |
            Select-Object -First 1

        if ($SMI) {
            & $SMI.Source `
                '--query-gpu=name,pcie.link.gen.current,pcie.link.width.current,temperature.gpu,power.draw,pstate,display_active' `
                '--format=csv' 2>$null
        }

        Write-Host "`n--- CUDA DRIVER VALIDATION ---" `
            -ForegroundColor Cyan

        $Test = @'
import ctypes as c
import hashlib
import os
import struct
import sys

def main():
    if struct.calcsize("P") != 8:
        raise RuntimeError("64-bit Python required")

    print("Python version:", sys.version.split()[0])
    print("Python architecture: 64-bit")

    cuda = c.WinDLL(
        os.path.join(
            os.environ["WINDIR"],
            "System32",
            "nvcuda.dll"
        )
    )

    I = c.c_int
    U = c.c_uint
    P = c.c_void_p
    Z = c.c_size_t
    D = c.c_uint64

    def bind(name, *args):
        fn = getattr(cuda, name)
        fn.argtypes = list(args)
        fn.restype = I
        return fn

    init = bind("cuInit", U)
    driver_version = bind(
        "cuDriverGetVersion", c.POINTER(I)
    )
    device_count = bind(
        "cuDeviceGetCount", c.POINTER(I)
    )
    device_by_bus = bind(
        "cuDeviceGetByPCIBusId",
        c.POINTER(I), c.c_char_p
    )
    device_name = bind(
        "cuDeviceGetName", P, I, I
    )
    attribute = bind(
        "cuDeviceGetAttribute", c.POINTER(I), I, I
    )
    create = bind(
        "cuCtxCreate_v2", c.POINTER(P), U, I
    )
    destroy = bind(
        "cuCtxDestroy_v2", P
    )
    allocate = bind(
        "cuMemAlloc_v2", c.POINTER(D), Z
    )
    release = bind(
        "cuMemFree_v2", D
    )
    upload = bind(
        "cuMemcpyHtoD_v2", D, P, Z
    )
    download = bind(
        "cuMemcpyDtoH_v2", P, D, Z
    )
    memset = bind(
        "cuMemsetD8_v2", D, c.c_ubyte, Z
    )
    synchronize = bind("cuCtxSynchronize")

    def check(result, operation):
        if result != 0:
            raise RuntimeError(
                f"{operation}: CUDA error {result}"
            )

    check(init(0), "CUDA initialization")
    print("CUDA initialization: PASS")

    version = I()
    check(
        driver_version(c.byref(version)),
        "Driver API version"
    )

    print("CUDA Driver API raw version:", version.value)
    print(
        "CUDA Driver API version:",
        f"{version.value // 1000}."
        f"{(version.value % 1000) // 10}"
    )

    count = I()
    check(
        device_count(c.byref(count)),
        "Device enumeration"
    )

    print("CUDA device count:", count.value)

    device = I()

    check(
        device_by_bus(
            c.byref(device),
            b"0000:01:00.0"
        ),
        "Target PCI device lookup"
    )

    name = c.create_string_buffer(256)

    check(
        device_name(name, len(name), device),
        "Device name"
    )

    gpu = name.value.decode("ascii", errors="replace")

    if "RTX A4000 Laptop GPU" not in gpu:
        raise RuntimeError("Unexpected CUDA device")

    print("CUDA target:", gpu)
    print("CUDA target PCI address: 0000:01:00.0")

    attrs = {
        "Compute capability major": 75,
        "Compute capability minor": 76,
        "Streaming multiprocessor count": 16,
        "Memory bus width bits": 37,
        "L2 cache bytes": 38,
        "Unified addressing": 41
    }

    for label, code in attrs.items():
        value = I()
        result = attribute(
            c.byref(value), code, device
        )

        if result == 0:
            print(f"{label}: {value.value}")
        else:
            print(f"{label}: UNAVAILABLE")

    context = P()
    pointer = D()
    size = 1024 * 1024

    try:
        check(
            create(c.byref(context), 0, device),
            "Context creation"
        )

        print("CUDA context creation: PASS")

        check(
            allocate(c.byref(pointer), size),
            "Device allocation"
        )

        print("Device allocation bytes:", size)

        source = bytes(range(256)) * 4096
        source_buffer = c.create_string_buffer(source)
        result_buffer = c.create_string_buffer(size)

        check(
            upload(pointer, source_buffer, size),
            "Host-to-device transfer"
        )

        check(
            download(result_buffer, pointer, size),
            "Device-to-host transfer"
        )

        check(
            synchronize(),
            "Transfer synchronization"
        )

        expected = hashlib.sha256(source).hexdigest()

        actual = hashlib.sha256(
            result_buffer.raw
        ).hexdigest()

        print("Expected SHA256:", expected)
        print("Returned SHA256:", actual)

        if actual != expected:
            raise RuntimeError("Transfer integrity mismatch")

        print("CUDA round-trip transfer: PASS")

        check(
            memset(pointer, 0xA5, size),
            "Device memory fill"
        )

        check(
            synchronize(),
            "Memory fill synchronization"
        )

        check(
            download(result_buffer, pointer, size),
            "Memory fill readback"
        )

        if result_buffer.raw != bytes([0xA5]) * size:
            raise RuntimeError("Memory fill mismatch")

        print("Device memory fill verification: PASS")

    finally:
        try:
            if pointer.value:
                check(
                    release(pointer),
                    "Device memory release"
                )
                print("Device memory release: PASS")
        finally:
            if context.value:
                check(
                    destroy(context),
                    "Context destruction"
                )
                print("CUDA context destruction: PASS")

    print("CUDA functional validation: PASS")


try:
    main()
except Exception as exc:
    if isinstance(exc, RuntimeError):
        print("CUDA validation HOLD:", str(exc))
    else:
        print(
            "CUDA validation HOLD:",
            type(exc).__name__
        )
    sys.exit(1)
'@

        $Test | & $Python.Source -I -B -

        $TestExit = $LASTEXITCODE

        Write-Host "`n--- POST-TEST NVIDIA STATE ---" `
            -ForegroundColor Cyan

        if ($SMI) {
            & $SMI.Source `
                '--query-gpu=name,pcie.link.gen.current,pcie.link.width.current,temperature.gpu,power.draw,pstate,display_active' `
                '--format=csv' 2>$null
        }

        Write-Host "`n--- VALIDATION SUMMARY ---" `
            -ForegroundColor Cyan

        Write-Host "CUDA test exit code: $TestExit"
        Write-Host 'Requested GPU allocation: 1 MiB'
        Write-Host 'Software installation: NO'
        Write-Host 'Firmware modification: NO'
        Write-Host 'Driver configuration changes: NO'
        Write-Host 'Automatic publication: NO'

        if ($TestExit -eq 0) {
            Write-Host 'DGFF-01C1: PASS' `
                -ForegroundColor Green
        }
        else {
            Write-Host 'DGFF-01C1: HOLD' `
                -ForegroundColor Yellow
        }
    }
    catch {
        Write-Host 'DGFF-01C1: HOLD - Prerequisite or execution failure' `
            -ForegroundColor Yellow
    }
    finally {
        Write-Host "`n===== DGFF-01C1 END =====" `
            -ForegroundColor Green
    }
}
