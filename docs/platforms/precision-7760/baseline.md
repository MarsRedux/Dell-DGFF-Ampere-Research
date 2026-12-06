
# Dell Precision 7760 — Ampere DGFF Reference Platform

Document revision: 1.0
Observation date: 2026-12-05
Evidence identifiers: DGFF-01A, DGFF-01B, DGFF-01C1, DGFF-01C2

## Purpose

This document establishes an experimentally tested software and hardware
reference baseline for the Dell Precision 7760 equipped with an NVIDIA
RTX A4000 Laptop GPU using Dell's proprietary DGFF form factor.

The broader research objective is to investigate the feasibility of operating
Dell Ampere DGFF GPU modules independently of their original mobile
workstation platforms through a custom PCIe adapter.

No functional desktop adapter is claimed to exist as a result of these tests.

## 1. Reference Platform

| Property | Observed value |
|---|---|
| Manufacturer | Dell Inc. |
| Platform | Precision 7760 |
| Motherboard product | 0H3D01 |
| Motherboard revision | A01 |
| System BIOS | 1.51.0 |
| Processor | Intel Core i9-11950H |
| Integrated GPU | Intel UHD Graphics |
| Discrete GPU | NVIDIA RTX A4000 Laptop GPU |
| Operating system family | Windows |
| NVIDIA driver | 621.40 |
| GPU VBIOS | 94.04.42.40.03 |
| Driver model | WDDM |
| Python runtime | 3.14.7, 64-bit |

## 2. PCI Hardware Identification

### NVIDIA Graphics Function

- Vendor ID: 10DE
- Device ID: 24B7
- Subsystem vendor ID: 1028
- Subsystem device ID: 0A6A
- Revision: A1
- PCI class: 030000
- PCI address: 0000:01:00.0
- Windows device status: OK
- Configuration Manager error code: 0

Hardware ID:

    PCI\VEN_10DE&DEV_24B7&SUBSYS_0A6A1028&REV_A1

### NVIDIA High Definition Audio Function

- Vendor ID: 10DE
- Device ID: 228B
- Subsystem vendor ID: 10DE
- Subsystem device ID: 0000
- Revision: A1
- PCI class: 040300
- PCI address: 0000:01:00.1
- Windows device status: OK

Hardware ID:

    PCI\VEN_10DE&DEV_228B&SUBSYS_000010DE&REV_A1

### Intel Integrated Graphics

- Vendor ID: 8086
- Device ID: 9A60
- Subsystem vendor ID: 1028
- Subsystem device ID: 0A6A
- Revision: 01
- Windows device status: OK
- Configuration Manager error code: 0

### Upstream PCIe Controller

- Device name: Intel PEG10 - 9A01
- Vendor ID: 8086
- Device ID: 9A01
- Subsystem vendor ID: 1028
- Subsystem device ID: 0A6A
- Revision: 05
- PCI class: 060400
- PCI address: 0000:00:01.0
- Windows device status: OK

Hardware ID:

    PCI\VEN_8086&DEV_9A01&SUBSYS_0A6A1028&REV_05

## 3. Observed PCIe Topology

    Intel PEG10 (8086:9A01)
    0000:00:01.0
        |
        | PCIe 4.0 x8, observed
        |
        +-- NVIDIA RTX A4000 Laptop GPU
        |   10DE:24B7 / 0000:01:00.0
        |
        +-- NVIDIA High Definition Audio
            10DE:228B / 0000:01:00.1

Both NVIDIA-SMI and Windows Plug and Play device properties reported
the following GPU endpoint characteristics:

| Property | NVIDIA-SMI | Windows PnP |
|---|---:|---:|
| Current PCIe generation | 4 | 4 |
| Maximum reported generation | 4 | 4 |
| Current link width | x8 | x8 |
| Maximum reported link width | x16 | x16 |

The two software interfaces may derive these values from the same
underlying PCIe configuration registers.

The upstream Intel controller's current and maximum link properties
were unavailable through the queried Windows device properties.

The observed x8 connection does not establish whether all 16 PCIe
lanes are physically routed through the DGFF connectors.

The cause of the observed x8 negotiation remains unresolved.

## 4. GPU Architecture and Firmware

| Property | Observed value |
|---|---:|
| Dedicated GPU memory | 8192 MiB |
| CUDA compute capability | 8.6 |
| Streaming multiprocessors | 40 |
| Memory bus width | 256 bits |
| L2 cache | 4194304 bytes |
| Unified virtual addressing | Supported |
| Maximum reported graphics clock | 1875 MHz |
| Maximum reported memory clock | 6001 MHz |
| CUDA Driver API version | 13.5 |
| CUDA Driver API raw version | 13050 |
| CUDA device count | 1 |
| Compute mode | Default |

The CUDA Driver API version describes the installed driver's reported
API compatibility. It does not establish that a corresponding CUDA
Toolkit is installed.

## 5. Reported Power Parameters

| Property | Observed value |
|---|---:|
| Default power limit | 115 W |
| Maximum reported power limit | 130 W |
| Minimum reported power limit | 1 W |
| Current enforced power limit | Unavailable |

These are software-reported parameters, not direct electrical measurements.

The reported minimum power limit does not demonstrate functional GPU
operation at 1 W.

The reported maximum power limit does not establish connector current
ratings, supply rail voltages or total module input requirements.

The NVIDIA-SMI display_mode query returned a deprecation message.

## 6. CUDA Memory Validation

Evidence identifier: DGFF-01C1

The NVIDIA CUDA Driver API was accessed directly through nvcuda.dll
using Python ctypes. No additional Python packages or CUDA Toolkit
installation were required for this test.

Test procedure:

1. Initialize the CUDA Driver API.
2. Locate the GPU by PCI address.
3. Create a CUDA context.
4. Allocate 1048576 bytes of device memory.
5. Upload a deterministic synthetic byte sequence.
6. Download the sequence.
7. Compare SHA-256 hashes.
8. Fill device memory with 0xA5.
9. Download and verify the filled buffer.
10. Release device memory and destroy the context.

Synthetic input definition:

    bytes(range(256)) * 4096

Expected and returned SHA-256:

    fbbab289f7f94b25736c58be46a994c441fd02552cc6022352e3d86d2fab7c83

Results:

- CUDA initialization: PASS
- Context creation: PASS
- Device allocation: PASS
- Bidirectional memory transfer: PASS
- SHA-256 comparison: PASS
- Device memory fill and verification: PASS
- Device memory release: PASS
- Context destruction: PASS
- Process exit code: 0

## 7. CUDA Compute Kernel Validation

Evidence identifier: DGFF-01C2

A custom PTX integer compute kernel was loaded and compiled by
the installed NVIDIA driver.

| Property | Value |
|---|---|
| PTX ISA version | 7.1 |
| Target architecture | sm_86 |
| Grid dimensions | 32 x 1 x 1 |
| Block dimensions | 128 x 1 x 1 |
| Threads per launch | 4096 |
| Kernel launches | 2 |
| Explicit device allocation | 16384 bytes |
| Verified integer results | 8192 |
| Incorrect results | 0 |

Kernel operation:

    output = (input * 3 + 7) & 0xFFFFFFFF

Pattern 1 input:

    i, for i in range(4096)

Pattern 2 input:

    ((i * 2654435761) ^ 0xA5A5A5A5) & 0xFFFFFFFF

Inputs and outputs were represented as little-endian unsigned
32-bit integers.

### PTX Source

```ptx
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
```

Original PTX SHA-256 (ASCII, LF line endings,
including one leading newline and one trailing newline):

    f90246562129ddb1c8777827d841675540732082bd57c8b4f4eac0dbbf4972e0

Pattern 1 expected and returned SHA-256:

    a2bf0efeb4449ec91644e757b0fb262eb43b68d6c39730661010781386c3cc43

Pattern 2 expected and returned SHA-256:

    a4f3b9aec2359b6c0472b228dcc1c4c08af7d3a97bd526afe8b906edf0370628

Both result buffers matched their CPU-generated references
byte for byte.

All explicitly allocated CUDA resources were released successfully.

Process exit code: 0.

## 8. Sampled Operating Conditions

| Test | Temperature before | Temperature after | Power before | Power after |
|---|---:|---:|---:|---:|
| Memory validation | 37.50 C | 37.91 C | 30.27 W | 33.59 W |
| Compute validation | 40.38 C | 41.00 C | 30.67 W | 34.85 W |

All four endpoint samples reported:

- PCIe generation: 4
- PCIe link width: x8
- Performance state: P0
- NVIDIA display_active: Disabled

These are individual pre-test and post-test samples.
They are not peak-power measurements, thermal benchmarks,
controlled idle measurements or sustained-load results.

## 9. Conclusions

The tested RTX A4000 DGFF configuration demonstrates:

- Successful PCIe enumeration in the original Dell host.
- Multifunction graphics and audio enumeration.
- PCIe 4.0 x8 operation.
- Successful NVIDIA driver initialization.
- Successful CUDA context creation.
- Verified bidirectional GPU memory transfers.
- Successful custom PTX kernel execution.
- Correct results across two deterministic compute patterns.

CUDA functionality was observed while the discrete GPU reported
no active display in the surrounding telemetry samples.

This does not establish standalone headless operation outside
the original Dell workstation.

## 10. Unresolved Engineering Questions

- Physical DGFF connector identification and pin numbering.
- PCIe differential lane routing.
- Physical availability of all 16 PCIe lanes.
- Reference clock and reset requirements.
- Auxiliary signals and sideband communication.
- Power rail voltages and current requirements.
- Power sequencing and initialization dependencies.
- Embedded controller and system firmware dependencies.
- VBIOS compatibility outside the original host.
- Thermal assembly and mounting requirements.
- Independent initialization on a standard desktop motherboard.
- Linux driver behavior.
- Multi-GPU enumeration and operation.

## 11. Evidence Boundaries

The observations in this document originate from one working
Precision 7760 reference platform.

The results do not establish compatibility with every DGFF
module revision or other Dell workstation model.

No firmware was flashed, no energized connectors were probed,
and no custom adapter was electrically tested.

The compute tests do not constitute full GPU memory testing,
Tensor Core validation, sustained stability testing or
independent desktop compatibility testing.

Do not interpret this document as a verified DGFF connector
pinout or an adapter construction specification.

Additional independently collected evidence is required before
any experimental electrical connection is attempted.
