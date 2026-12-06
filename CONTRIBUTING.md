
# Contributing to Dell DGFF Ampere Research

## Welcome

Contributions are welcome from everyone, regardless of professional
qualifications, educational background, or experience level.

This project is a collaborative effort to understand Dell DGFF
GPU modules and investigate the feasibility of independent
desktop PCI Express operation.

There are no participation fees, paid membership requirements,
or monetary compensation arrangements.

## Areas Where Contributions Are Needed

- Electrical engineering
- PCB reverse engineering
- Connector identification
- PCI Express signal integrity
- GPU repair and diagnostics
- Power delivery and sequencing
- Embedded controller analysis
- Firmware characterization
- Mechanical measurements
- Thermal engineering
- CAD and PCB design
- Windows and Linux driver testing
- CUDA functional testing
- Technical documentation
- Research verification

Corrections, unanswered questions, and unsuccessful experiments
are also valuable contributions.

## How to Contribute

### GitHub Issues

Use GitHub Issues to submit:

- Research findings
- Technical questions
- Proposed experiments
- Component identification
- Documentation corrections
- Compatibility observations
- Negative experimental results
- Relevant publicly available references

### Pull Requests

To propose changes to the repository:

1. Fork the repository.
2. Create a branch in your fork.
3. Add or update the relevant documentation or research material.
4. Describe the evidence supporting your changes.
5. Submit a pull request.
6. Participate in the review process if clarification is needed.

Direct write access to the primary repository is not required.

## Evidence Classification

All technical claims should use one of the following classifications:

| Classification | Definition |
|---|---|
| VERIFIED | Directly observed or experimentally reproduced |
| DOCUMENTED | Supported by identifiable manufacturer documentation |
| DERIVED | Calculated or inferred from established evidence |
| HYPOTHESIS | Plausible but not experimentally established |
| UNKNOWN | Insufficient evidence |

A hypothesis must not be presented as a verified electrical fact.

Independent replication is encouraged whenever practical.

## Recommended Research Submission Format

Provide as much of the following information as reasonably possible:

- Workstation manufacturer and model
- Motherboard product number and revision
- GPU model
- GPU module part number and revision
- Relevant firmware versions
- Operating system and driver version
- Test equipment and measurement method
- Test conditions
- Expected result
- Observed result
- Supporting photographs or measurements
- Known limitations
- Evidence classification
- References

Incomplete findings are welcome when their limitations are clearly
identified.

## Electrical and Mechanical Research

Connector mappings should identify the relevant hardware revision,
connector orientation, pin numbering convention, measurement method,
and supporting evidence.

Clearly distinguish continuity measurements from powered measurements.

Never assume that physically identical connectors have identical
electrical assignments across different hardware generations.

Do not present an unverified connector map as safe for experimental
wiring or powered operation.

## Photographs and Supporting Evidence

Original photographs are encouraged.

Before submitting photographs:

- Remove identifying serial numbers and service tags.
- Remove personal information and unrelated surroundings.
- Remove unnecessary image metadata.
- Clearly identify connector orientation.
- Include an appropriate measurement scale where useful.
- Identify the applicable hardware model and revision.

Do not redistribute copyrighted manufacturer photographs or proprietary
documentation without appropriate permission.

## Privacy and Security

Do not submit:

- Passwords or authentication credentials
- API keys or access tokens
- Personal email addresses without authorization
- Hardware serial numbers or service tags
- Private IP addresses or network configurations
- Hostnames or personal filesystem paths
- Unredacted diagnostic reports
- Confidential manufacturer material

Executable contributions must be understandable, reviewable, and
limited to their stated research purpose.

Scripts should clearly disclose any file modifications, installations,
network requests, elevated privilege requirements, or hardware changes.

Unexpected executable behavior is grounds for rejection.

## Safety

This project does not currently provide a validated DGFF electrical
pinout or a proven desktop adapter design.

Incorrect electrical connections can permanently damage equipment.

Contributors should not perform hazardous experiments solely on the
basis of unverified research findings.

Appropriate equipment, electrical safety practices, and qualified
engineering review are essential for experimental hardware development.

## Attribution and Licensing

Contributors retain ownership of their original contributions.

Contributions must be compatible with the applicable project license
described in LICENSING.md.

Contributors must have the necessary rights to submit their material.

Attribution through GitHub usernames, pseudonyms, commit history,
and appropriate documentation acknowledgments is welcome.

No copyright transfer or financial compensation is required.

## Community Conduct

Technical disagreement is welcome when supported by evidence.

Treat contributors respectfully, acknowledge uncertainty, correct
mistakes transparently, and prioritize reproducible findings over
unsupported assertions.

Harassment, personal attacks, spam, malicious code, and deliberate
misrepresentation are not acceptable.

## Shared Objective

The long-term objective is to make DGFF hardware better understood,
more reusable, more repairable, and potentially accessible for
independent computing applications.

Every useful contribution helps establish the shared knowledge
needed to determine whether that objective is technically achievable.
