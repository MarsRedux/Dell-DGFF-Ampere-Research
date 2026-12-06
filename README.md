
# Dell DGFF Ampere Research

Independent, community-driven hardware research investigating Dell's
proprietary Dell Graphics Form Factor (DGFF) GPU modules, with an initial
focus on NVIDIA Ampere-generation workstation graphics cards.

## Project Objective

Investigate the feasibility of operating Dell DGFF GPU modules outside
their original mobile workstation platforms using a custom desktop
PCI Express adapter.

The intended applications include:

- General-purpose GPU computing
- Machine learning and inference
- Scientific computing
- Hardware reuse and repair
- Affordable workstation acceleration
- Multi-GPU compute systems
- Reduction of electronic waste

This is an independent research project, not a finished adapter design
or a commercially supported product.

## Reference Hardware

The initial research platform is a functioning Dell Precision 7760.

| Component | Reference hardware |
|---|---|
| Workstation | Dell Precision 7760 |
| Motherboard | 0H3D01, revision A01 |
| Processor | Intel Core i9-11950H |
| GPU | NVIDIA RTX A4000 Laptop GPU |
| GPU architecture | NVIDIA Ampere |
| GPU memory | 8 GiB |
| Observed PCIe connection | PCIe 4.0 x8 |
| Maximum reported link capability | PCIe 4.0 x16 |
| CUDA compute capability | 8.6 |
| Default reported GPU power limit | 115 W |
| Maximum reported GPU power limit | 130 W |

## Research Findings

The following capabilities have been experimentally verified within
the original Dell Precision 7760 platform:

- Standard PCIe device enumeration
- Graphics and audio multifunction enumeration
- PCIe 4.0 x8 link negotiation
- NVIDIA driver initialization
- CUDA context creation
- Bidirectional GPU memory transfers
- SHA-256 memory transfer integrity
- Device memory fill and verification
- Custom PTX kernel compilation and execution
- 8192 verified integer computation results with zero mismatches

These findings establish a reference baseline for future experimental
hardware and adapter validation.

They do not establish independent desktop compatibility.

## Documentation

| Document | Description |
|---|---|
| [Precision 7760 Reference Baseline](docs/platforms/precision-7760/baseline.md) | Hardware identification, PCIe topology, firmware, CUDA validation and experimental results |

Additional documentation will be added as evidence becomes available.

## Research Roadmap

### Phase 1 - Software Characterization

- [x] Platform identification
- [x] GPU hardware identification
- [x] PCIe endpoint characterization
- [x] Upstream PCIe topology
- [x] Auxiliary PCIe function identification
- [x] CUDA initialization
- [x] GPU memory integrity validation
- [x] Custom compute kernel validation
- [x] Initial reference documentation
- [ ] Publish reproducibility tools

### Phase 2 - Existing Research and Documentation

- [ ] Manufacturer documentation
- [ ] Existing DGFF adapter projects
- [ ] GPU module revision catalog
- [ ] Connector manufacturer identification
- [ ] Publicly available component datasheets
- [ ] Existing board-level research

### Phase 3 - Mechanical Characterization

- [ ] PCB dimensions
- [ ] Connector dimensions
- [ ] Connector orientation and pitch
- [ ] Mounting geometry
- [ ] Cooling assembly compatibility
- [ ] Mechanical differences between GPU modules

### Phase 4 - Electrical Characterization

- [ ] Connector pin numbering
- [ ] Ground identification
- [ ] Power rail identification
- [ ] PCIe differential pair mapping
- [ ] Reference clock requirements
- [ ] Reset requirements
- [ ] Sideband signals
- [ ] Power sequencing
- [ ] Embedded controller dependencies

### Phase 5 - Firmware and Initialization

- [ ] VBIOS characterization
- [ ] System firmware dependencies
- [ ] Host initialization requirements
- [ ] Windows driver compatibility
- [ ] Linux driver compatibility
- [ ] Independent compute initialization

### Phase 6 - Desktop Adapter Feasibility

- [ ] Consolidated electrical requirements
- [ ] Power delivery requirements
- [ ] PCIe signal integrity requirements
- [ ] Thermal design requirements
- [ ] Preliminary adapter design
- [ ] Independent engineering review
- [ ] Prototype validation
- [ ] Multi-GPU validation

## Community Contributions

Contributions are welcome from individuals with experience in:

- Dell mobile workstation hardware
- PCB reverse engineering
- PCI Express signal integrity
- Electrical engineering
- GPU board-level repair
- Connector identification
- Embedded systems
- Firmware analysis
- CAD and PCB design
- Linux and NVIDIA driver development

Particularly valuable contributions include original PCB photographs,
verified measurements, connector identification, component datasheets,
reproducible experiments and documented negative results.

Please distinguish direct observations from engineering deductions
and unverified hypotheses.

Do not submit personal information, credentials, device serial numbers,
proprietary material that cannot lawfully be redistributed, or
unverified electrical pinouts presented as established facts.

## Evidence Standards

Research findings should be classified as:

| Classification | Meaning |
|---|---|
| Verified | Directly observed or experimentally reproduced |
| Documented | Supported by identifiable manufacturer documentation |
| Derived | Calculated or inferred from established evidence |
| Hypothesis | Plausible but not experimentally verified |
| Unknown | Insufficient evidence to establish a conclusion |

Unsuccessful experiments and negative findings are valuable research
evidence and should be documented.

## Safety

DGFF connector pinouts, power requirements and initialization
dependencies have not yet been established by this project.

Incorrect electrical connections may permanently damage GPU modules,
motherboards, power supplies or other equipment.

No experimental wiring or energized probing should be attempted
solely on the basis of unverified information in this repository.

## Independence

This project is independently maintained and is not affiliated with,
endorsed by or sponsored by Dell Technologies or NVIDIA.

All trademarks belong to their respective owners.

## Project Status

Active exploratory research.

A working independent desktop PCIe adapter has not yet been
demonstrated by this project.
