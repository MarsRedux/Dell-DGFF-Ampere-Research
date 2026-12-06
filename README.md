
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
| Memory interface | 256-bit |
| Streaming multiprocessors | 40 |
| L2 cache | 4 MiB |
| Observed PCIe connection | PCIe 4.0 x8 |
| Maximum reported link capability | PCIe 4.0 x16 |
| CUDA compute capability | 8.6 |
| CUDA Driver API | 13.5 |
| Default reported GPU power limit | 115 W |
| Maximum reported GPU power limit | 130 W |

## Research Findings

The following capabilities have been experimentally verified within
the original Dell Precision 7760 platform:

- Standard PCIe device enumeration
- Graphics and audio multifunction enumeration
- Upstream Intel PEG10 PCIe controller identification
- PCIe 4.0 x8 link negotiation
- Agreement between NVIDIA-SMI and Windows PCIe properties
- NVIDIA driver initialization
- CUDA context creation
- Bidirectional GPU memory transfers
- SHA-256 memory transfer integrity
- Device memory fill and verification
- Custom PTX kernel compilation and execution
- 8192 verified integer computation results with zero mismatches
- Successful CUDA resource cleanup

The discrete GPU reported no active display in the telemetry samples
collected before and after the CUDA validation tests.

These findings establish a reference baseline for future experimental
hardware and adapter validation.

They do not establish independent desktop compatibility, physical
connector assignments, or standalone headless operation outside
the original Dell workstation.

## Existing Community Research

Independent DGFF adapter research has already been undertaken
by other members of the hardware engineering community.

Relevant projects include:

- [DGFF Immobilizer](https://github.com/a-little-wifi/dgff-immobilizer)
- [DGFF GPU Adapter](https://github.com/wszeto9/DGFF-GPU-Adapter)

These projects provide useful preliminary research into DGFF
connector characterization and desktop PCIe adapter development.

The current project seeks to complement existing research through
experimental characterization of Ampere-generation DGFF hardware,
reproducible software testing, and collaborative documentation.

Compatibility between different DGFF hardware generations must
not be assumed.

Existing projects and their contributors are credited in the
research reference catalog.

## Documentation and Resources

### Research

| Document | Description |
|---|---|
| [Precision 7760 Reference Baseline](docs/platforms/precision-7760/baseline.md) | Experimentally observed hardware specifications, PCIe topology, firmware and CUDA validation |
| [Existing DGFF Research](docs/references/existing-research.md) | Existing adapter projects, manufacturer documentation and community findings |

### Reproducibility Tools

| Utility | Purpose |
|---|---|
| [Research Utility Guide](tools/README.md) | Requirements, supported hardware, execution instructions and result interpretation |
| [Hardware Discovery](tools/hardware-discovery.ps1) | Platform identification, PCIe topology and GPU characterization |
| [CUDA Memory Validation](tools/cuda-memory-validation.ps1) | CUDA initialization and memory transfer integrity |
| [CUDA Kernel Validation](tools/cuda-kernel-validation.ps1) | Custom PTX kernel execution and computational correctness |

All three utilities have been initially qualified on the original
Precision 7760 reference workstation.

Broader hardware compatibility remains subject to independent
testing and community validation.

### Community Participation

| Resource | Purpose |
|---|---|
| [Submit Research Findings](https://github.com/MarsRedux/Dell-DGFF-Ampere-Research/issues/new/choose) | Share hardware measurements, experimental results or technical questions |
| [Contribution Guidelines](CONTRIBUTING.md) | Evidence standards, submission procedures and contributor expectations |
| [Licensing Policy](LICENSING.md) | Open-source software, documentation and future hardware licensing |
| [Security Policy](SECURITY.md) | Responsible disclosure and executable contribution requirements |
| [Research Disclaimer](DISCLAIMER.md) | Experimental limitations and hardware safety |
| [MIT License](LICENSE) | Software reuse, modification and redistribution permissions |

## Open Research Commitment

This project is intended to remain freely accessible to everyone.

No donations, royalties, sponsorships, participation fees, or
monetary compensation are requested.

Independent contributions, corrections, experimental findings,
negative results, and engineering proposals are welcome.

The objective is to build shared technical knowledge that benefits
the hardware repair, reuse, and computing communities.

Contributors retain ownership of their original work and receive
attribution under the applicable project licenses.

Commercial and noncommercial use is permitted under the applicable
license terms.

Future original hardware designs are intended to use reciprocal
open hardware licensing to help keep distributed design improvements
accessible to the community.

## Research Roadmap

### Phase 1 - Software Characterization

- [x] Platform identification
- [x] GPU hardware identification
- [x] PCIe endpoint characterization
- [x] Upstream PCIe topology
- [x] Auxiliary PCIe function identification
- [x] CUDA initialization
- [x] CUDA memory integrity validation
- [x] Custom compute kernel validation
- [x] Initial reference documentation
- [x] Add reproducibility tools to repository
- [ ] Independent community replication
- [ ] Broader hardware compatibility testing

### Phase 2 - Existing Research and Documentation

- [x] Manufacturer documentation (initial review)
- [x] Existing DGFF adapter projects (initial review)
- [x] Initial community research reference catalog
- [ ] GPU module revision catalog
- [ ] Connector manufacturer identification
- [ ] Publicly available component datasheets
- [ ] Existing board-level research
- [ ] Cross-generation DGFF compatibility matrix
- [ ] Collaboration with existing DGFF researchers

### Phase 3 - Mechanical Characterization

- [ ] PCB dimensions
- [ ] Connector dimensions
- [ ] Connector orientation and pitch
- [ ] Mounting geometry
- [ ] Cooling assembly compatibility
- [ ] Mechanical differences between GPU modules
- [ ] Original high-resolution PCB photographs
- [ ] Mechanical reference drawings

### Phase 4 - Electrical Characterization

- [ ] Connector pin numbering
- [ ] Ground identification
- [ ] Power rail identification
- [ ] PCIe differential pair mapping
- [ ] Physical PCIe lane availability
- [ ] Reference clock requirements
- [ ] Reset requirements
- [ ] Sideband signals
- [ ] Power sequencing
- [ ] Embedded controller dependencies
- [ ] Independent verification of electrical findings

### Phase 5 - Firmware and Initialization

- [ ] VBIOS characterization
- [ ] System firmware dependencies
- [ ] Host initialization requirements
- [ ] Independent Windows driver compatibility
- [ ] Linux driver compatibility
- [ ] Independent compute initialization
- [ ] Standalone headless operation

### Phase 6 - Desktop Adapter Feasibility

- [ ] Consolidated electrical requirements
- [ ] Power delivery requirements
- [ ] PCIe signal integrity requirements
- [ ] Thermal design requirements
- [ ] Preliminary adapter design
- [ ] Independent engineering review
- [ ] Prototype validation
- [ ] Sustained compute stability
- [ ] Multi-GPU validation
- [ ] Reproducible open hardware design documentation

Completed roadmap entries represent the specific documented work
performed to date, not exhaustive validation of an entire research
category.

## Community Contributions

Contributions are welcome from individuals of all experience levels,
including those with backgrounds in:

- Dell mobile workstation hardware
- PCB reverse engineering
- PCI Express signal integrity
- Electrical engineering
- GPU board-level repair
- Connector identification
- Embedded systems
- Firmware analysis
- CAD and PCB design
- Thermal engineering
- Linux and NVIDIA driver development
- Technical documentation
- Hardware repair and reuse

Particularly valuable contributions include original PCB photographs,
verified measurements, connector identification, component datasheets,
reproducible experiments and documented negative results.

Professional engineering credentials are not required to participate.

Even small observations, corrections, or relevant references may
help resolve larger engineering questions.

### How to Participate

1. Review the existing research documentation.
2. Submit findings or technical questions through GitHub Issues.
3. Fork the repository if you wish to propose documentation or
   software changes.
4. Submit a pull request containing the proposed changes and
   supporting evidence.
5. Participate in the technical review process where necessary.

Direct write access to the primary repository is not required.

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed submission
requirements and research evidence standards.

### Current Research Priorities

Community assistance is particularly valuable in the following areas:

- Identifying the connector manufacturers and part numbers used
  in Precision 7X60 DGFF hardware.
- Determining whether the observed PCIe x8 connection reflects
  physical motherboard or GPU module routing.
- Identifying electrical and mechanical differences between
  earlier DGFF implementations and Ampere-generation modules.
- Documenting GPU power delivery and initialization dependencies.
- Collecting comparable reference data from RTX A3000, A4000,
  and A5000 DGFF configurations.
- Evaluating existing adapter research for potential applicability
  to Ampere-generation hardware.

These are unresolved engineering questions, not established
electrical specifications.

## Evidence Standards

Research findings should be classified as:

| Classification | Meaning |
|---|---|
| VERIFIED | Directly observed or experimentally reproduced |
| DOCUMENTED | Supported by identifiable manufacturer documentation |
| DERIVED | Calculated or inferred from established evidence |
| HYPOTHESIS | Plausible but not experimentally verified |
| UNKNOWN | Insufficient evidence to establish a conclusion |

External community reports should be identified as such until
independently verified.

Unsuccessful experiments and negative findings are valuable research
evidence and should be documented.

Please distinguish direct observations from engineering deductions
and unverified hypotheses.

Do not submit personal information, credentials, device serial numbers,
proprietary material that cannot lawfully be redistributed, or
unverified electrical pinouts presented as established facts.

## Reproducibility

Research utilities and documented test procedures are intended to
allow independent contributors to reproduce the project's findings.

When submitting experimental results, identify the relevant hardware
configuration, firmware versions, operating system, driver version,
test methodology, and known limitations.

Successful results on one hardware configuration do not guarantee
equivalent behavior on another configuration.

See the [Research Utility Guide](tools/README.md) for supported
configurations, execution requirements, privacy safeguards,
and result interpretation.

## Safety

DGFF connector pinouts, power requirements, and initialization
dependencies have not yet been established by this project.

Incorrect electrical connections may permanently damage GPU modules,
motherboards, power supplies, or other equipment.

No experimental wiring or energized probing should be attempted
solely on the basis of unverified information in this repository.

Software-reported GPU power parameters must not be interpreted
as verified connector ratings or electrical supply requirements.

Experimental hardware development requires appropriate equipment,
technical judgment, and independent engineering verification.

Review all executable contributions before running them.

See [DISCLAIMER.md](DISCLAIMER.md) and [SECURITY.md](SECURITY.md)
for additional information.

## Licensing

| Material | License |
|---|---|
| Original software and research utilities | MIT |
| Eligible original research documentation | MIT and CC BY 4.0 |
| Future eligible original hardware designs | Intended CERN-OHL-S-2.0 |
| Third-party material | Respective owner's applicable terms |

The future hardware license will be formally applied when original
hardware designs are introduced into the repository.

No completed adapter design is currently represented as licensed
open hardware.

See [LICENSE](LICENSE) and [LICENSING.md](LICENSING.md) for details.

## Independence

This project is independently maintained and is not affiliated with,
endorsed by, or sponsored by Dell Technologies, NVIDIA, CERN,
or any other hardware manufacturer or organization.

All trademarks belong to their respective owners.

External projects and publications remain the work of their
respective authors.

## Project Status

Active exploratory research.

| Research milestone | Status |
|---|---|
| Original host hardware characterization | Completed |
| PCIe topology identification | Completed |
| Basic CUDA memory validation | Completed |
| Custom CUDA kernel validation | Completed |
| Reproducibility utilities | Available in repository |
| Initial existing research review | Completed |
| Independent community replication | Pending |
| Mechanical characterization | Pending |
| Electrical connector characterization | Pending |
| Standalone desktop initialization | Unverified |
| Functional desktop adapter | Not demonstrated |

A working independent desktop PCIe adapter has not yet been
demonstrated by this project.

The long-term objective is to make DGFF hardware better understood,
more repairable, more reusable, and potentially accessible for
affordable independent computing applications.

All constructive contributions are welcome.
