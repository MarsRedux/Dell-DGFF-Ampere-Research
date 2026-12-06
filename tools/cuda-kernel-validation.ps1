# SPDX-License-Identifier: MIT
# Dell DGFF Ampere Research
# CUDA kernel validation - reference implementation v0.1.0
# Evidence: DGFF-01C2; tested on Precision 7760 / RTX A4000 Laptop GPU.
# Fixed reference target 0000:01:00.0; other hardware not qualified.
# Requires Windows, PowerShell 7, native 64-bit Python and NVIDIA driver.
# Review code and output before sharing; no automatic publication.

& {
    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $false

    Write-Host "`n===== DGFF-01C2 BEGIN =====" -ForegroundColor Green
    Write-Host 'Mode: Bounded GPU compute kernel validation'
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
            throw 'Native Python unavailable'
        }

        $SMI = Get-Command nvidia-smi.exe `
            -CommandType Application `
            -ErrorAction SilentlyContinue |
            Select-Object -First 1

        $Fields = 'name,pcie.link.gen.current,pcie.link.width.current,temperature.gpu,power.draw,pstate,display_active'

        Write-Host "`n--- PRE-TEST NVIDIA STATE ---" `
            -ForegroundColor Cyan

        if ($SMI) {
            & $SMI.Source "--query-gpu=$Fields" `
                '--format=csv' 2>$null
        }

        Write-Host "`n--- CUDA COMPUTE VALIDATION ---" `
            -ForegroundColor Cyan

        $Test = @'
import ctypes as c
import hashlib
import os
import struct
import sys
from contextlib import ExitStack

# Child-process setting only.
# Prevent persistent CUDA JIT cache creation.
os.environ["CUDA_CACHE_DISABLE"] = "1"

PTX = r"""
.version 7.1
.target sm_86
.address_size 64

.visible .entry dgff_compute(
    .param .u64 buffer
)
{
    .reg .b32 %r<8>;
    .reg .b64 %rd<4>;

    ld.param.u64 %rd1, [buffer];

    mov.u32 %r1, %ctaid.x;
    mov.u32 %r2, %ntid.x;
    mov.u32 %r3, %tid.x;

    mad.lo.u32 %r4, %r1, %r2, %r3;

    mul.wide.u32 %rd2, %r4, 4;
    add.u64 %rd3, %rd1, %rd2;

    ld.global.u32 %r5, [%rd3];
    mul.lo.u32 %r6, %r5, 3;
    add.u32 %r7, %r6, 7;
    st.global.u32 [%rd3], %r7;

    ret;
}
"""

def main():
    if struct.calcsize("P") != 8:
        raise RuntimeError("64-bit Python required")

    print("Python version:", sys.version.split()[0])
    print("CUDA disk cache disabled for child process: YES")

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

    lookup = bind(
        "cuDeviceGetByPCIBusId",
        c.POINTER(I), c.c_char_p
    )

    get_name = bind(
        "cuDeviceGetName", P, I, I
    )

    attr = bind(
        "cuDeviceGetAttribute",
        c.POINTER(I), I, I
    )

    create = bind(
        "cuCtxCreate_v2",
        c.POINTER(P), U, I
    )

    destroy = bind("cuCtxDestroy_v2", P)

    load = bind(
        "cuModuleLoadData",
        c.POINTER(P), P
    )

    unload = bind("cuModuleUnload", P)

    get_function = bind(
        "cuModuleGetFunction",
        c.POINTER(P), P, c.c_char_p
    )

    allocate = bind(
        "cuMemAlloc_v2",
        c.POINTER(D), Z
    )

    release = bind("cuMemFree_v2", D)

    upload = bind(
        "cuMemcpyHtoD_v2", D, P, Z
    )

    download = bind(
        "cuMemcpyDtoH_v2", P, D, Z
    )

    launch = bind(
        "cuLaunchKernel",
        P,
        U, U, U,
        U, U, U,
        U,
        P,
        c.POINTER(P),
        c.POINTER(P)
    )

    synchronize = bind("cuCtxSynchronize")

    def check(result, operation):
        if result != 0:
            raise RuntimeError(
                f"{operation}: CUDA error {result}"
            )

    def cleanup(fn, resource, label):
        check(fn(resource), label)
        print(f"{label}: PASS")

    check(init(0), "CUDA initialization")

    device = I()

    check(
        lookup(
            c.byref(device),
            b"0000:01:00.0"
        ),
        "PCI device lookup"
    )

    name = c.create_string_buffer(256)

    check(
        get_name(name, len(name), device),
        "GPU identification"
    )

    gpu = name.value.decode(
        "ascii", errors="replace"
    )

    if "RTX A4000 Laptop GPU" not in gpu:
        raise RuntimeError("Unexpected GPU")

    print("GPU:", gpu)

    major = I()
    minor = I()

    check(
        attr(c.byref(major), 75, device),
        "Compute capability major"
    )

    check(
        attr(c.byref(minor), 76, device),
        "Compute capability minor"
    )

    if (major.value, minor.value) != (8, 6):
        raise RuntimeError(
            "Unexpected compute capability"
        )

    print("Compute capability: 8.6")
    print("PTX target: sm_86")
    print("PTX ISA version: 7.1")

    ptx_bytes = PTX.encode("ascii")

    print(
        "PTX SHA256:",
        hashlib.sha256(ptx_bytes).hexdigest()
    )

    context = P()
    module = P()
    kernel = P()
    pointer = D()

    count = 4096
    size = count * 4

    with ExitStack() as stack:
        check(
            create(
                c.byref(context),
                0,
                device
            ),
            "Context creation"
        )

        stack.callback(
            cleanup,
            destroy,
            context,
            "CUDA context destruction"
        )

        print("CUDA context creation: PASS")

        image = c.create_string_buffer(ptx_bytes)

        check(
            load(c.byref(module), image),
            "PTX module loading and JIT compilation"
        )

        stack.callback(
            cleanup,
            unload,
            module,
            "PTX module unload"
        )

        print("PTX module loading: PASS")

        check(
            get_function(
                c.byref(kernel),
                module,
                b"dgff_compute"
            ),
            "Kernel lookup"
        )

        print("Kernel lookup: PASS")

        check(
            allocate(c.byref(pointer), size),
            "GPU memory allocation"
        )

        stack.callback(
            cleanup,
            release,
            pointer,
            "GPU memory release"
        )

        print("GPU allocation bytes:", size)
        print("Grid dimensions: 32 x 1 x 1")
        print("Block dimensions: 128 x 1 x 1")
        print("Total threads:", count)

        arguments = (P * 1)(
            c.cast(c.byref(pointer), P)
        )

        for test in (1, 2):
            print(f"\n--- COMPUTE PATTERN {test} ---")

            if test == 1:
                values = [
                    i for i in range(count)
                ]
            else:
                values = [
                    ((i * 2654435761) ^ 0xA5A5A5A5)
                    & 0xFFFFFFFF
                    for i in range(count)
                ]

            expected_values = [
                (x * 3 + 7) & 0xFFFFFFFF
                for x in values
            ]

            source = struct.pack(
                f"<{count}I", *values
            )

            expected = struct.pack(
                f"<{count}I", *expected_values
            )

            source_buffer = c.create_string_buffer(
                source
            )

            result_buffer = c.create_string_buffer(
                size
            )

            check(
                upload(pointer, source_buffer, size),
                "Input upload"
            )

            check(
                launch(
                    kernel,
                    32, 1, 1,
                    128, 1, 1,
                    0,
                    None,
                    arguments,
                    None
                ),
                "GPU kernel launch"
            )

            check(
                synchronize(),
                "Kernel completion"
            )

            print("GPU kernel execution: PASS")

            check(
                download(
                    result_buffer,
                    pointer,
                    size
                ),
                "Result download"
            )

            actual = result_buffer.raw

            expected_hash = hashlib.sha256(
                expected
            ).hexdigest()

            actual_hash = hashlib.sha256(
                actual
            ).hexdigest()

            print("Expected SHA256:", expected_hash)
            print("Returned SHA256:", actual_hash)

            if actual != expected:
                actual_values = struct.unpack(
                    f"<{count}I", actual
                )

                mismatches = sum(
                    a != b
                    for a, b in zip(
                        actual_values,
                        expected_values
                    )
                )

                print("Mismatched values:", mismatches)

                raise RuntimeError(
                    "Compute result integrity failure"
                )

            print("Verified integer results:", count)
            print("Mismatched values: 0")
            print("Compute pattern: PASS")

    print("\nTotal verified integer results: 8192")
    print("Compute patterns passed: 2/2")
    print("CUDA kernel validation: PASS")


try:
    main()
except Exception as exc:
    if isinstance(exc, RuntimeError):
        print("CUDA compute HOLD:", str(exc))
    else:
        print(
            "CUDA compute HOLD:",
            type(exc).__name__
        )

    sys.exit(1)
'@

        $Test | & $Python.Source -I -B -

        $TestExit = $LASTEXITCODE

        Write-Host "`n--- POST-TEST NVIDIA STATE ---" `
            -ForegroundColor Cyan

        if ($SMI) {
            & $SMI.Source "--query-gpu=$Fields" `
                '--format=csv' 2>$null
        }

        Write-Host "`n--- VALIDATION SUMMARY ---" `
            -ForegroundColor Cyan

        Write-Host "CUDA test exit code: $TestExit"
        Write-Host 'Requested GPU allocation: 16 KiB'
        Write-Host 'Requested compute kernel launches: 2'
        Write-Host 'Software installation: NO'
        Write-Host 'Firmware modifications: NO'
        Write-Host 'Persistent environment changes: NO'
        Write-Host 'Driver configuration changes: NO'
        Write-Host 'Automatic publication: NO'

        if ($TestExit -eq 0) {
            Write-Host 'DGFF-01C2: PASS' `
                -ForegroundColor Green
        }
        else {
            Write-Host 'DGFF-01C2: HOLD' `
                -ForegroundColor Yellow
        }
    }
    catch {
        Write-Host 'DGFF-01C2: HOLD - Prerequisite or execution failure' `
            -ForegroundColor Yellow
    }
    finally {
        Write-Host "`n===== DGFF-01C2 END =====" `
            -ForegroundColor Green
    }
}
