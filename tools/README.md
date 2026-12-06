
# DGFF Research Utilities

## Purpose

These utilities provide reproducible hardware discovery and CUDA
functional validation procedures for Dell DGFF research.

The initial reference platform is a Dell Precision 7760 equipped
with an NVIDIA RTX A4000 Laptop GPU.

All utilities are freely available under the MIT License.

## Available Utilities

| Utility | Purpose | Version |
|---|---|---|
| [hardware-discovery.ps1](hardware-discovery.ps1) | Platform identification, PCIe topology, firmware and GPU telemetry | 0.1.0 |
| [cuda-memory-validation.ps1](cuda-memory-validation.ps1) | CUDA initialization and memory transfer integrity | 0.1.0 |
| [cuda-kernel-validation.ps1](cuda-kernel-validation.ps1) | PTX kernel execution and computational correctness | 0.1.0 |

## Requirements

- Windows operating system
- PowerShell 7
- Installed and functioning NVIDIA graphics driver
- NVIDIA System Management Interface (nvidia-smi)
- Native 64-bit Python installation for CUDA validation

Python 3.14.7 was used on the original reference platform.

A separate CUDA Toolkit installation is not required for the
current CUDA validation procedures.

No third-party Python packages are required.

Administrator privileges are not required by design.

## Supported Hardware

The hardware discovery utility is intended for Dell Precision
systems containing a single NVIDIA display adapter.

It has been experimentally qualified on the Precision 7760
with an NVIDIA RTX A4000 Laptop GPU.

The CUDA validation utilities are original reference
implementations restricted to:

- Dell Precision 7760
- NVIDIA RTX A4000 Laptop GPU
- PCI address 0000:01:00.0

The compute kernel additionally targets compute capability 8.6
using PTX ISA version 7.1.

Other configurations remain unverified.

The presence of compatible hardware does not guarantee
that every diagnostic field will be available.

## Execution

Review the complete source code before running any utility.

Download the desired script from this repository, inspect its
contents, and execute it locally using PowerShell 7.

Alternatively, the complete reviewed script may be pasted
directly into an existing PowerShell 7 session.

Do not execute unreviewed scripts directly from remote URLs.

Do not disable operating system security protections simply
to run these utilities.

Recommended execution order:

1. Hardware discovery
2. CUDA memory validation
3. CUDA compute kernel validation

Do not proceed to subsequent tests if unexpected hardware
behavior or instability occurs.

## Hardware Discovery

The hardware discovery utility collects:

- Platform manufacturer and model
- Motherboard product and revision
- Processor identification
- BIOS and VBIOS versions
- PCI hardware identifiers
- PCI bus, device and function addresses
- Immediate upstream PCIe controller
- Associated NVIDIA PCI functions
- PCIe link generation and width
- GPU memory capacity
- Available power parameters
- Sampled GPU temperature and power consumption
- NVIDIA driver information

The utility uses selected hardware properties rather than
printing unrestricted diagnostic reports.

The script cross-checks the NVIDIA PCI address against
Windows device enumeration.

## CUDA Memory Validation

The memory validation utility performs:

- CUDA initialization
- Device enumeration
- PCI device identification
- Compute capability discovery
- CUDA context creation
- Allocation of 1 MiB of device memory
- Host-to-device transfer
- Device-to-host transfer
- SHA-256 integrity comparison
- Device memory fill and verification
- Explicit resource cleanup

The test uses deterministic synthetic data.

No personal files are transferred to GPU memory by the test.

A successful result establishes basic CUDA memory functionality,
not complete VRAM health or sustained stability.

## CUDA Compute Kernel Validation

The compute validation utility performs:

- CUDA initialization
- Compute capability verification
- PTX module loading and compilation
- GPU kernel execution
- CPU reference calculation
- Exact output comparison
- SHA-256 integrity comparison
- Explicit resource cleanup

Test configuration:

| Parameter | Value |
|---|---|
| PTX ISA | 7.1 |
| Architecture | sm_86 |
| Thread blocks | 32 |
| Threads per block | 128 |
| Threads per launch | 4096 |
| Kernel launches | 2 |
| Explicit device allocation | 16 KiB |
| Total verified integer results | 8192 |

The tested operation is unsigned 32-bit integer arithmetic.

This is not a performance benchmark, Tensor Core test,
thermal stress test, or comprehensive stability test.

## Result Interpretation

### COLLECTION COMPLETE

All requested NVIDIA diagnostic fields were returned.

### PARTIAL COLLECTION

Some diagnostic fields were unavailable, but useful
hardware information was collected.

Unavailable fields do not necessarily indicate hardware failure.

For example, the current enforced GPU power limit was unavailable
on the original working reference platform.

### PASS

The executed functional validation completed successfully.

A passing result applies only to the specific tests performed.

### HOLD

The utility could not complete its intended procedure.

Possible causes include unsupported hardware, unavailable
software prerequisites, driver limitations, or test errors.

A HOLD result does not independently establish hardware failure.

## Privacy

These utilities are designed to avoid intentionally printing:

- Service tags
- Hardware serial numbers
- GPU UUIDs
- Personal email addresses
- Network configurations
- Authentication credentials
- Raw device instance identifiers

Hardware and firmware combinations may nevertheless provide
some system fingerprinting information.

Review all output manually before submitting it publicly.

Copy only the relevant results between the utility's BEGIN
and END markers.

Do not include complete console transcripts, which may reveal
usernames, filesystem paths, or unrelated commands.

## Hardware and System Interaction

The utilities do not intentionally:

- Install software
- Modify firmware
- Change persistent driver settings
- Overclock hardware
- Modify GPU power limits
- Initiate network connections
- Upload results automatically

CUDA initialization and GPU queries may temporarily change
GPU activity, memory usage, power consumption, and temperature.

Driver-managed CUDA context overhead may exceed the explicitly
requested test allocation.

## Submitting Results

Use GitHub Issues or pull requests to submit reviewed findings.

Include:

- Utility filename and version
- Repository commit identifier
- Workstation model
- Motherboard revision
- GPU model and module part number, if known
- Driver and firmware versions
- Relevant sanitized output
- Unexpected results
- Known limitations

Negative results are welcome.

Do not remove relevant failure information merely because a
test did not complete successfully.

See the repository's CONTRIBUTING.md for evidence standards.

## Limitations

All three utilities were initially qualified on one reference
workstation.

Successful execution does not establish:

- Independent desktop DGFF compatibility
- Verified connector pin assignments
- Electrical power rail requirements
- Sustained GPU stability
- Full GPU memory integrity
- Linux compatibility
- Multi-GPU compatibility

Additional independently collected evidence is required.

## License

MIT License.

See the repository LICENSE and LICENSING.md files.
