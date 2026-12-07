# DGFF Engineering Toolchain

Version: 0.1.0
Date: 2026-12-07
Status: Initial software qualification complete within documented scope; physical measurement qualification pending.

## Purpose

Establish a reproducible engineering workflow for mechanical
characterization, dimensional image analysis, CAD reconstruction,
and preparation of public DGFF research evidence.

Contributors are not required to use identical operating systems
or software versions. Equivalent independently validated tools
and methodologies are welcome.

## Reference Environment

| Component | Version |
|---|---|
| Reference workstation | Dell Precision 7760 |
| Operating system | Windows 11 |
| PowerShell | 7.7.0 |
| FreeCAD | 26.3.0 |
| KiCad installation package | 10.0.8 |
| Fiji / ImageJ | 2.18.0 / 1.54p |
| ExifTool | 13.64 |

These versions describe the initial reference environment,
not mandatory project dependencies.

## Software Roles

| Software | Research purpose |
|---|---|
| FreeCAD | Mechanical modeling and STEP interchange |
| KiCad | Future schematic and PCB development |
| Fiji / ImageJ | Calibrated photographic measurement |
| ExifTool | Metadata inspection and sanitization |
| PowerShell | Automation, evidence management and hashing |

## Qualification Summary

| Qualification | Result |
|---|---|
| FreeCAD installation and execution | PASS |
| Synthetic mechanical modeling | PASS |
| STEP export and reimport | PASS |
| KiCad CLI availability | PASS |
| Fiji numerical spatial calibration | PASS |
| ExifTool synthetic JPEG sanitization | PASS |
| Measurement template creation | PASS |
| Private specimen workspace preparation | PASS |

These results apply to the tested reference environment.

They do not establish manufacturing accuracy, electrical
compatibility, PCB design validity, or physical measurement
uncertainty.

## Mechanical CAD Qualification

A synthetic mechanical specimen was generated in FreeCAD.

The workflow included solid geometry creation, mounting-hole
representation, native document preservation, STEP export,
and STEP reimport with numerical geometry verification.

The synthetic specimen is not a reconstruction of any actual
DGFF GPU module.

No production-ready adapter geometry has been established.

## Dimensional Image Analysis

Fiji was qualified using a synthetic 700 x 700 pixel image
and a calibration reference of 200 pixels representing 20 mm.

| Measurement | Expected | Reported |
|---|---:|---:|
| Pixel width | 0.100 mm | 0.100 mm |
| Pixel height | 0.100 mm | 0.100 mm |
| Reference length | 20.000 mm | 20.000 mm |
| Horizontal length | 30.000 mm | 30.000 mm |
| Vertical length | 40.000 mm | 40.000 mm |
| Diagonal length | 50.000 mm | 50.000 mm |

All five qualification checks passed with zero deviation
at the reported precision.

The first macro attempt failed because the ImageJ command
name omitted the trailing periods in Set Scale...

The corrected macro completed successfully.

The original failed attempt was retained in the private
qualification records.

This test verifies numerical software behavior only.

Actual photographic measurement requires independent
evaluation of reference-scale accuracy, perspective,
lens distortion, feature visibility, optical resolution,
and measurement uncertainty.

## Photograph Privacy Qualification

ExifTool was tested using a synthetic 32 x 24 pixel JPEG
containing deliberately fabricated identifying metadata.

All nine qualification checks passed:

- Synthetic identity metadata present before sanitization.
- Synthetic GPS metadata present before sanitization.
- Synthetic capture timestamp present before sanitization.
- Target metadata groups removed.
- Synthetic identity markers removed.
- JPEG image-data SHA-256 preserved.
- Image dimensions preserved.
- Private original file unchanged.
- Sanitized file differs from the original.

The original and sanitized JPEG image-data hashes matched.

The full-file hashes differed as expected.

This qualification does not guarantee anonymity for actual
hardware photographs or establish support for every image
format.

Visible serial numbers, barcodes, reflections, shipping
labels, and other identifying features require separate
visual inspection.

Image orientation and color-management requirements must
also be considered before removing metadata.

## Evidence Management

Each independently acquired specimen should have a unique
research identifier.

The reference specimen workspace separates:

- Receiving inspection.
- Original photographs.
- Instrument verification.
- Physical measurements.
- Optical analysis.
- CAD reconstruction.
- Native-platform validation.
- Publication staging.
- Research reports.

Original photographs and measurement records are preserved
separately from publication copies.

The initial reference workspace contains nine research
subdirectories and ten template files, excluding the
initial integrity manifest.

The measurement inventory includes the 20 feature categories
defined in the mechanical characterization protocol.

Unmeasured fields remain blank rather than being populated
with estimated or invented dimensions.

## Research Integrity

- Preserve original evidence.
- Record the actual hardware revision.
- Maintain measurement-to-photograph traceability.
- Record instrument resolution and uncertainty separately.
- Distinguish observed, documented and inferred findings.
- Retain failed qualification attempts.
- Use SHA-256 to establish file integrity.
- Independently cross-check critical dimensions.
- Keep private records separate from publication materials.

A matching hash establishes file consistency, not the
correctness of an engineering claim.

## Manufacturer Documentation

Obtain proprietary manufacturer drawings and CAD resources
directly from the applicable manufacturer.

Do not redistribute restricted technical documents or
incorporate proprietary geometry into publicly distributed
models without appropriate permission.

The project licenses apply to original project contributions,
not third-party proprietary materials.

## Remaining Qualification

| Research requirement | Status |
|---|---|
| Physical measuring instrument verification | Pending |
| Photographic scale verification | Pending |
| Actual GPU module dimensional characterization | Pending |
| Independent mechanical cross-check | Pending |
| Native-platform T1200 validation | Pending |
| DGFF electrical characterization | Pending |
| Adapter PCB design validation | Pending |
| Standalone desktop operation | Not demonstrated |

Successful software qualification does not authorize
energized testing or experimental wiring.

## Official Software Resources

- [FreeCAD](https://www.freecad.org/)
- [KiCad](https://www.kicad.org/)
- [Fiji / ImageJ](https://imagej.net/software/fiji/)
- [ExifTool](https://exiftool.org/)
- [PowerShell](https://github.com/PowerShell/PowerShell)

## Related Research

- [Mechanical Characterization Protocol](mechanical-characterization-protocol.md)
- [Hardware Compatibility Matrix](compatibility-matrix.md)
- [Power Connector Identification](power-connector-identification.md)
- [Precision 7760 Reference Baseline](../platforms/precision-7760/baseline.md)

## Revision History

| Version | Date | Description |
|---|---|---|
| 0.1.0 | 2026-12-07 | Initial engineering software qualification summary and evidence-management workflow |
