
# Dell DGFF Ampere Research

**What if we could take a removable GPU out of a Dell laptop and use it as a graphics or compute accelerator in a regular desktop computer?**

That is the idea behind this project.

Dell produced several generations of mobile workstations with removable, proprietary graphics cards known as DGFF (Dell Graphics Form Factor) modules. Many of these cards contain capable NVIDIA GPUs with substantial amounts of dedicated VRAM, yet their usefulness is largely limited to the laptops they were originally designed for.

This repository is an attempt to change that through open research, experimentation, and community collaboration.

The initial focus is on NVIDIA Ampere-generation DGFF modules used in the Dell Precision 7560 and 7760, particularly the RTX A3000, RTX A4000, and RTX A5000 Laptop GPUs.

There is no working desktop adapter from this project yet. The goal is to determine whether one can be developed and to make everything we learn along the way freely available.

## Why This Project Exists

Building a capable workstation has become increasingly difficult to justify financially. Between the cost of GPUs, system memory, and other components, putting together a machine for local AI, machine learning, scientific computing, or even general experimentation can quickly become expensive.

At the same time, used workstation laptop GPUs sometimes appear on the secondary market for considerably less than conventional desktop graphics cards with similar memory capacities.

The RTX A5000 Laptop GPU, for example, has 16 GB of dedicated VRAM. That is a potentially useful amount of memory for local AI inference and other computational workloads. Unfortunately, purchasing one of these modules does not mean you can simply install it in a desktop PCIe slot.

The GPU itself is capable hardware. The problem is understanding and adapting the proprietary interface surrounding it.

These modules could potentially offer a more affordable route to GPU acceleration if we can establish how to operate them independently.

Imagine being able to purchase a retired workstation GPU, install it on an open-source PCIe adapter, provide appropriate power and cooling, and use it inside an ordinary desktop or server.

That would open up some interesting possibilities:

- Affordable GPU acceleration for desktop computers and servers.
- Lower-cost access to larger amounts of VRAM.
- More accessible local AI and machine learning.
- Multi-GPU computing using repurposed workstation hardware.
- Reuse of functional GPUs from damaged or retired laptops.
- Reduced electronic waste.
- More affordable hardware for students, researchers, and enthusiasts.

Whether this is technically and economically practical remains to be seen.

Rather than leave the question unanswered, this project exists to investigate it openly.

## A Community Effort

I am a hardware enthusiast, not a professional electrical engineer or GPU designer. My experience is limited compared with many of the people who work with these systems professionally, but I have access to a functioning reference workstation and am willing to collect evidence, perform tests, document findings, and share what I learn.

I do not expect to solve every part of this problem alone.

Someone with PCB repair experience might recognize a connector that I cannot identify. Someone familiar with PCI Express might understand the signal routing. Someone with embedded systems experience might recognize an initialization requirement. Another person might have a damaged motherboard or spare DGFF module available for investigation.

Individually, these observations might seem insignificant. Together, they could provide enough information to make a functional desktop adapter possible.

That is what I hope this repository can become: a shared place where people interested in repurposing laptop GPUs can combine their knowledge rather than repeatedly investigate the same problems in isolation.

There is no financial compensation, donation, sponsorship, royalty, or participation fee being requested.

The research is intended to be open, freely accessible, and useful to anyone interested in advancing it.

## Reference Hardware

The initial research is being conducted using a functioning Dell Precision 7760 equipped with an NVIDIA RTX A4000 Laptop GPU.

This provides a known working configuration against which future findings, hardware revisions, and experimental adapter designs can be compared.

| Component | Reference hardware |
|---|---|
| Workstation | Dell Precision 7760 |
| Motherboard | 0H3D01 |
| Motherboard revision | A01 |
| Processor | Intel Core i9-11950H |
| Integrated graphics | Intel UHD Graphics |
| Discrete GPU | NVIDIA RTX A4000 Laptop GPU |
| GPU architecture | NVIDIA Ampere |
| GPU memory | 8 GiB |
| Memory interface | 256-bit |
| Streaming multiprocessors | 40 |
| L2 cache | 4 MiB |
| Observed PCIe connection | PCIe 4.0 x8 |
| Maximum reported PCIe capability | PCIe 4.0 x16 |
| CUDA compute capability | 8.6 |
| CUDA Driver API | 13.5 |
| Default reported GPU power limit | 115 W |
| Maximum reported GPU power limit | 130 W |

Detailed hardware identifiers, firmware versions, PCIe topology, test methodology, and experimental results are available in the reference platform documentation.

[View the Precision 7760 Reference Baseline](docs/platforms/precision-7760/baseline.md)

## Potential GPU Candidates

The following Ampere-generation laptop GPUs are of particular interest.

| GPU | Dedicated VRAM | Research status |
|---|---:|---|
| NVIDIA RTX A3000 Laptop GPU | 6 GB | Reference data needed |
| NVIDIA RTX A4000 Laptop GPU | 8 GB | Initial testing completed |
| NVIDIA RTX A5000 Laptop GPU | 16 GB | Reference data needed |

These are candidate GPU models, not a confirmed compatibility list.

The RTX A5000 is particularly interesting because of its 16 GB of dedicated memory and potential usefulness as a compute accelerator.

Other DGFF generations may also be worth investigating, but differences in connector assignments, power delivery, firmware, and physical construction must be understood before compatibility can be assumed.

## What We Have Established So Far

The initial investigation focused on understanding how the RTX A4000 operates inside its original Dell workstation without modifying the hardware.

The following capabilities have been observed or experimentally verified:

- Standard PCI Express device enumeration.
- NVIDIA graphics and audio multifunction enumeration.
- Identification of the upstream Intel PEG10 PCIe controller.
- PCIe 4.0 x8 link negotiation.
- Agreement between NVIDIA-SMI and Windows PCIe device properties.
- Successful NVIDIA driver initialization.
- Successful CUDA context creation.
- Bidirectional GPU memory transfers.
- SHA-256 verification of transferred data.
- Device memory fill and verification.
- Successful compilation and execution of a custom PTX kernel.
- Correct results across 8,192 integer calculations.
- Successful cleanup of allocated CUDA resources.

The discrete GPU also reported no active display in the telemetry samples taken before and after the CUDA tests.

These results demonstrate that the module can perform general-purpose GPU computing within its original Dell host without an active NVIDIA display being reported in those samples.

They do not yet demonstrate that the GPU can initialize or operate independently of the Dell motherboard.

That distinction is important.

### Observed PCIe Topology

The reference workstation exposes the GPU through the following logical PCIe topology:

    Intel PEG10 PCIe Controller
    8086:9A01
    0000:00:01.0
        |
        | PCIe 4.0 x8
        |
        +-- NVIDIA RTX A4000 Laptop GPU
        |   10DE:24B7
        |   0000:01:00.0
        |
        +-- NVIDIA High Definition Audio
            10DE:228B
            0000:01:00.1

Although the GPU reports a maximum link capability of PCIe 4.0 x16, the observed connection is PCIe 4.0 x8.

Whether this reflects the physical design of the DGFF interface, motherboard routing, GPU module routing, or another platform limitation remains an open question.

## What Would a Desktop Adapter Require?

The basic concept is to connect a DGFF GPU module to a conventional desktop PCI Express interface while providing everything the module requires to initialize and operate.

Conceptually:

    Desktop motherboard
            |
       PCIe interface
            |
    Experimental DGFF adapter
            |
       DGFF GPU module
            |
      Appropriate cooling

    Supporting requirements:
    - Power delivery
    - Power sequencing
    - Reference clock
    - Reset and auxiliary signals
    - Firmware initialization
    - Driver compatibility

This is a conceptual arrangement, not an electrical schematic or validated adapter design.

The PCIe connection is only one part of the problem.

We still need to understand the physical connectors, electrical assignments, supply voltages, initialization dependencies, cooling requirements, and any communication that occurs between the GPU and its original host.

The ultimate objective would be an openly documented, reproducible adapter design that allows compatible DGFF modules to operate in conventional desktop or server hardware.

If display output proves difficult to implement, independent CUDA compute operation alone would still be a valuable milestone.

## Existing Community Research

This is not the first attempt to investigate DGFF desktop compatibility.

Other members of the hardware community have already put considerable effort into understanding earlier DGFF implementations and developing experimental adapters.

Relevant projects include:

- [DGFF Immobilizer by a-little-wifi](https://github.com/a-little-wifi/dgff-immobilizer)
- [DGFF GPU Adapter by wszeto9](https://github.com/wszeto9/DGFF-GPU-Adapter)

These projects are valuable starting points, particularly for connector characterization, PCB design, and understanding earlier DGFF hardware.

This repository is not intended to compete with or replace their work.

Instead, the intention is to complement existing research by collecting reproducible evidence from Ampere-generation hardware and investigating differences that may exist between DGFF generations.

Where possible, collaboration with existing researchers is encouraged.

Additional manufacturer documentation, comparative modular GPU research, and community observations are collected here:

[Existing DGFF Research and Technical References](docs/references/existing-research.md)

External designs and findings must be evaluated against the specific hardware generation being investigated. Earlier DGFF adapter designs should not be assumed electrically compatible with Ampere-generation modules.

## Documentation and Resources

### Research Documentation

| Document | Description |
|---|---|
| [Precision 7760 Reference Baseline](docs/platforms/precision-7760/baseline.md) | Hardware identifiers, PCIe topology, firmware, GPU specifications, and experimental CUDA results |
| [Existing DGFF Research](docs/references/existing-research.md) | Existing adapter projects, manufacturer documentation, and community findings |

### Reproducible Research Tools

The tools used during the initial investigation are included so others can reproduce the experiments and compare their results.

| Utility | Purpose |
|---|---|
| [Research Utility Guide](tools/README.md) | Requirements, supported hardware, execution instructions, and result interpretation |
| [Hardware Discovery](tools/hardware-discovery.ps1) | Platform identification, PCIe topology, firmware, and GPU characterization |
| [CUDA Memory Validation](tools/cuda-memory-validation.ps1) | CUDA initialization and memory transfer integrity |
| [CUDA Kernel Validation](tools/cuda-kernel-validation.ps1) | Custom PTX kernel execution and computational correctness |

All three utilities have been initially qualified on the original Precision 7760 reference workstation.

The hardware discovery utility is intended to support additional Dell Precision configurations containing a single NVIDIA GPU, although broader compatibility remains unverified.

The current CUDA validation scripts retain the original reference platform restrictions.

Please review the utility documentation and source code before running them.

### Community Resources

| Resource | Purpose |
|---|---|
| [Submit Research Findings](https://github.com/MarsRedux/Dell-DGFF-Ampere-Research/issues/new/choose) | Share measurements, experiments, questions, or observations |
| [Contribution Guidelines](CONTRIBUTING.md) | Information about contributing to the project |
| [Licensing Policy](LICENSING.md) | Software, documentation, and future hardware licensing |
| [Security Policy](SECURITY.md) | Responsible disclosure and executable contribution requirements |
| [Research Disclaimer](DISCLAIMER.md) | Experimental limitations and hardware safety |
| [MIT License](LICENSE) | Software reuse, modification, and redistribution rights |

## Where Help Is Needed Most

The following areas would benefit considerably from community involvement.

### Connector Identification

Identifying the manufacturer, model, pitch, dimensions, and pin count of the connectors used on Precision 7X60 DGFF modules.

If you recognize one of these connectors or have access to a relevant datasheet, that information alone could be extremely useful.

### PCB and Motherboard Research

High-resolution photographs, component identification, board revision comparisons, and documented observations from damaged or retired hardware.

A nonfunctional motherboard or GPU module may still provide valuable research evidence.

### PCI Express Routing

Understanding how PCIe lanes, reference clocks, reset signals, and related connections are routed through the DGFF interface.

We are particularly interested in establishing why the Precision 7760 reference GPU operates at x8 despite reporting x16 capability.

### Power Delivery

Understanding which electrical supplies the module requires, how those supplies are delivered, and whether the original motherboard controls any part of the startup sequence.

Software-reported power limits are available, but they do not establish physical electrical requirements.

### Firmware and Initialization

Determining whether the GPU can initialize through a conventional PCIe host or whether it depends on Dell-specific firmware, embedded controller communication, or other platform behavior.

### Mechanical and Thermal Design

Developing an understanding of the module dimensions, mounting requirements, cooling interfaces, and physical constraints that would affect a future adapter.

### Additional Working Reference Systems

Comparable data from other Precision owners would be valuable, particularly from systems equipped with RTX A3000 or RTX A5000 DGFF modules.

Different motherboard revisions, GPU revisions, firmware versions, and operating systems may reveal important differences.

## Research Roadmap

### Phase 1 - Software Characterization

- [x] Platform identification
- [x] GPU hardware identification
- [x] PCIe endpoint characterization
- [x] Upstream PCIe topology identification
- [x] Auxiliary PCIe function identification
- [x] CUDA initialization
- [x] GPU memory integrity validation
- [x] Custom compute kernel validation
- [x] Initial reference documentation
- [x] Add reproducibility tools to repository
- [ ] Independent community replication
- [ ] Broader hardware compatibility testing

### Phase 2 - Existing Research and Documentation

- [x] Initial manufacturer documentation review
- [x] Initial review of existing DGFF adapter projects
- [x] Initial community research reference catalog
- [ ] GPU module revision catalog
- [ ] Connector manufacturer identification
- [ ] Component datasheet collection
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
- [ ] Independent CUDA initialization
- [ ] Standalone headless operation

### Phase 6 - Desktop Adapter Development

- [ ] Consolidate verified electrical requirements
- [ ] Establish power delivery requirements
- [ ] Establish PCIe signal integrity requirements
- [ ] Establish thermal design requirements
- [ ] Preliminary adapter design
- [ ] Independent engineering review
- [ ] Prototype development
- [ ] Initial PCIe enumeration outside the original host
- [ ] Independent NVIDIA driver initialization
- [ ] Independent CUDA functional validation
- [ ] Sustained compute stability testing
- [ ] Multi-GPU validation
- [ ] Publish reproducible open hardware designs
- [ ] Evaluate total adapter and deployment costs

Completed entries represent the specific documented work performed so far. They do not imply that an entire research category has been exhaustively validated.

The roadmap may change as new information becomes available.

## How to Contribute

You do not need to be an electrical engineer, programmer, or professional hardware technician to contribute.

If you have information that might help, it is welcome.

Examples of useful contributions include:

- Original photographs of DGFF GPU modules.
- Photographs of damaged or retired Dell motherboards.
- Connector identification.
- Dell GPU and motherboard part numbers.
- Mechanical measurements.
- Documented electrical observations.
- Relevant component datasheets.
- Publicly accessible technical references.
- Firmware and driver observations.
- Reproducible CUDA test results.
- Comparisons between different DGFF generations.
- Corrections to existing documentation.
- Experimental adapter designs.
- Failed experiments and negative results.

Knowing that something does not work can be just as useful as discovering something that does.

### Submit an Issue

If you have a finding, question, observation, or idea, the easiest way to participate is through GitHub Issues.

[Submit a Research Finding or Technical Question](https://github.com/MarsRedux/Dell-DGFF-Ampere-Research/issues/new/choose)

You do not need to have a complete solution before contributing.

### Submit a Pull Request

If you would like to improve the documentation, add research tools, or contribute technical material directly:

1. Fork this repository.
2. Create a branch in your fork.
3. Make your proposed changes.
4. Include the evidence supporting those changes.
5. Submit a pull request.

Contributions are reviewed before being merged into the primary repository.

This keeps the research organized and helps prevent unverified claims from being mistaken for established electrical specifications.

See [CONTRIBUTING.md](CONTRIBUTING.md) for additional information.

## Research and Evidence Standards

Because the eventual goal involves connecting expensive electronic hardware to systems it was not originally designed for, accuracy matters.

Throughout this repository, findings should be distinguished using the following classifications:

| Classification | Meaning |
|---|---|
| VERIFIED | Directly observed or experimentally reproduced |
| DOCUMENTED | Supported by identifiable manufacturer documentation |
| DERIVED | Calculated or inferred from established evidence |
| HYPOTHESIS | Plausible explanation that has not been experimentally verified |
| UNKNOWN | Insufficient evidence to establish a conclusion |

External community reports should be identified as such until independently verified.

When possible, document the relevant hardware revision, test conditions, equipment, methodology, and limitations.

Nobody is expected to know everything.

It is better to identify an uncertainty than to present an assumption as an electrical fact.

## Privacy and Responsible Research

Before submitting photographs, diagnostic output, or other research material, remove any unnecessary personal or sensitive information.

This includes:

- Hardware serial numbers and service tags.
- Personal email addresses.
- Usernames and private filesystem paths.
- Network information.
- Authentication credentials.
- Confidential or unauthorized third-party material.

Please share only information that is relevant to the research and that you have permission to distribute.

Do not upload proprietary schematics, firmware, or other copyrighted material unless you have the necessary redistribution rights.

Publicly accessible manufacturer documentation can generally be referenced through links.

## Hardware Safety

This project does not currently provide a verified DGFF connector pinout or a proven desktop adapter.

Incorrect electrical connections can permanently damage a GPU module, motherboard, power supply, or other equipment and may create a risk of fire or personal injury.

Do not assume that physically similar DGFF connectors have identical electrical assignments.

Do not interpret software-reported GPU power parameters as established connector ratings or supply voltage requirements.

Experimental electrical work requires appropriate equipment, technical judgment, and independent verification.

All executable contributions should be reviewed before being run.

See [DISCLAIMER.md](DISCLAIMER.md) and [SECURITY.md](SECURITY.md) for additional information.

## Open Source and Licensing

The intention is for this research to remain freely accessible.

No donations, sponsorships, royalties, or monetary compensation are requested.

Contributors retain ownership of their original work and receive attribution under the applicable licenses.

| Material | License |
|---|---|
| Original software and research utilities | MIT |
| Eligible original research documentation | MIT and CC BY 4.0 |
| Future eligible original hardware designs | Intended CERN-OHL-S-2.0 |
| Third-party material | Respective owner's applicable terms |

Commercial and noncommercial use is permitted under the applicable license conditions.

If someone eventually develops a commercially manufactured adapter based on appropriately licensed project research, that would not be contrary to the purpose of this project.

The important thing is that the community continues to have access to the original research and that future hardware designs licensed under reciprocal terms remain available as required by those terms.

The intended hardware license will be formally applied when original adapter designs are introduced into the repository.

See [LICENSE](LICENSE) and [LICENSING.md](LICENSING.md) for additional information.

## Project Status

This is an active, early-stage hardware research project.

| Milestone | Status |
|---|---|
| Original host hardware characterization | Completed |
| PCIe topology identification | Completed |
| Basic CUDA memory validation | Completed |
| Custom CUDA kernel validation | Completed |
| Reproducibility utilities | Available |
| Initial existing research review | Completed |
| Independent community replication | Pending |
| Mechanical characterization | Pending |
| Electrical connector characterization | Pending |
| Standalone desktop initialization | Unverified |
| Functional desktop adapter | Not demonstrated |

A working independent desktop PCIe adapter has not yet been demonstrated by this project.

## Independence

This project is independently maintained and is not affiliated with, endorsed by, or sponsored by Dell Technologies, NVIDIA, CERN, or any other hardware manufacturer or organization.

Manufacturer names and product identifiers are used for hardware identification and research purposes.

External projects and publications remain the work of their respective authors.

## Looking Ahead

There is a substantial amount of capable computing hardware sitting in retired laptops, damaged workstations, repair shops, and secondary-market inventories.

Some of that hardware may have years of useful life remaining, but proprietary interfaces make repurposing it difficult.

If we can collectively understand those interfaces, we may be able to turn hardware that would otherwise remain unused into practical desktop GPU accelerators.

That could make capable computing hardware more accessible to people who cannot justify the cost of conventional high-end GPUs.

I cannot promise that this project will result in a working adapter. There may be electrical, firmware, or economic limitations that ultimately make it impractical.

But I believe the idea is worth investigating.

If enough people contribute their knowledge, experience, measurements, and ideas, we may be able to accomplish something that none of us could easily accomplish alone.

Let's see if we can get laptop GPUs running in desktops.
