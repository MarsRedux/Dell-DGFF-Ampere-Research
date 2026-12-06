# DGFF Mechanical Characterization Protocol

Version: 0.1.0
Date: 2026-12-06
Status: Proposed research procedure; awaiting physical hardware and contributor review.

## Purpose

Establish a reproducible method for documenting the mechanical
characteristics of Dell DGFF GPU modules and associated interposers.

The initial research specimens are two NVIDIA T1200 4 GB modules
advertised under Dell part number 0476GF, independently acquired
from the same seller by MarsRedux and wszeto9.

Identical PCB revisions and electrical compatibility have not
yet been established.

## Research Objectives

- Establish accurate PCB geometry.
- Determine interposer-to-interposer spacing.
- Document electrical contact-array geometry.
- Identify alignment and mounting features.
- Characterize soldered mounting nuts and their attachment.
- Document the GPU power connector.
- Produce reproducible mechanical drawings and CAD models.
- Compare independently measured specimens.

## Safety and Hardware Preservation

All initial measurements shall be conducted with the module
unpowered and disconnected from other hardware.

Use appropriate electrostatic discharge protection.

Do not apply external power, modify firmware, remove soldered
components, alter connectors, or perform destructive testing
during mechanical characterization.

Do not compress, bend, scrape, or probe delicate interposer
contacts with caliper jaws.

Preserve the original condition of the research specimens.

Native laptop installation requires separate confirmation of
mechanical, cooling, electrical, and firmware compatibility.

## Equipment

Recommended equipment:

- Digital calipers with a 150 mm measurement range,
  0.01 mm resolution, and specified accuracy of
  +/- 0.02 mm or better.
- Known dimensional calibration reference.
- Metric steel ruler.
- ESD mat and wrist strap.
- High-resolution digital camera.
- Stable camera mount.
- Calibrated optical measurement equipment where required.
- Mechanical CAD software supporting STEP export.

Instrument resolution shall not be represented as measurement
accuracy.

## Specimen Identification

Record the following for each specimen:

- Research specimen identifier.
- GPU model.
- Advertised Dell part number.
- Observed Dell part number.
- PCB model identifier.
- PCB revision.
- Interposer identifiers.
- Power connector identifiers.
- Included accessories.
- Observed physical condition.
- Native functionality validation status.

Unique serial numbers, personal information, and purchase
documentation shall not be published.

Suggested specimen identifiers:

- T1200-MR-001
- T1200-WS-001

## Coordinate System

Orient the board with the GPU package facing upward.

Select and photograph a clearly identifiable primary board
datum and secondary orientation datum.

Define the coordinate origin and positive X, Y, and Z axes
explicitly in the measurement record.

All feature coordinates shall reference the same datum system.

Reverse-side photographs and measurements must account for
the change in viewing orientation.

Do not combine coordinates from different specimens without
confirming their respective datum definitions.

## Measurement Inventory

| ID | Feature | Required measurements |
|---|---|---|
| M001 | PCB outline | Overall length and width |
| M002 | PCB substrate | Thickness |
| M003 | PCB cutouts | Position, width, depth, radius |
| M004 | Interposer A | Length, width, orientation |
| M005 | Interposer B | Length, width, orientation |
| M006 | Interposer spacing | X and Y center offsets |
| M007 | Contact array A | Rows, columns, pitch, extent |
| M008 | Contact array B | Rows, columns, pitch, extent |
| M009 | Alignment features | Coordinates and dimensions |
| M010 | Mounting holes | Center coordinates and diameter |
| M011 | Soldered nuts | Diameter, height, position |
| M012 | Nut attachment | Photographic documentation |
| M013 | Power connector | Envelope and position |
| M014 | GPU package | Position, dimensions, height |
| M015 | Memory packages | Position and clearance |
| M016 | VRM components | Position and clearance |
| M017 | Front-side envelope | Maximum component heights |
| M018 | Back-side envelope | Maximum component heights |
| M019 | Interposer assembly | Orientation and visible geometry |
| M020 | Mechanical interfaces | Relevant fasteners and supports |

Interposer contact-array centers and connector body centers
shall be distinguished where they are not coincident.

Contact pitch and connector-to-connector spacing are separate
measurement categories.

## Measurement Procedure

1. Inspect and document the specimen as received.
2. Identify the PCB and connector markings.
3. Establish the coordinate system.
4. Check measuring equipment against a known reference.
5. Photograph the specimen before taking measurements.
6. Record dimensions in millimeters.
7. Repeat critical measurements at least three times.
8. Record instrument specifications and measurement method.
9. Record measurement uncertainty and repeatability.
10. Independently cross-check critical dimensions.
11. Identify measurements requiring better equipment.
12. Preserve original measurement records.

Do not estimate missing dimensions or substitute dimensions
from visually similar modules.

## Proposed Accuracy Targets

These targets are research objectives, not manufacturer
tolerances or guarantees of achievable measurement uncertainty.

| Feature | Uncertainty target |
|---|---|
| Overall PCB dimensions | +/- 0.10 mm |
| PCB thickness | +/- 0.05 mm |
| Mounting feature coordinates | +/- 0.05 mm |
| Interposer center spacing | +/- 0.05 mm |
| Alignment feature coordinates | +/- 0.05 mm |
| Component clearance envelopes | +/- 0.20 mm |

Fine contact geometry requires manufacturer documentation or
appropriately calibrated optical measurement.

Measurements that do not meet these targets shall retain
their actual uncertainty and limitations.

## Photographic Documentation

Obtain the following photographs where safely accessible:

- Complete GPU-facing PCB surface.
- Complete reverse PCB surface.
- Perpendicular photographs with a physical scale.
- Each accessible PCB edge.
- Interposer mating surfaces.
- Interposer alignment features.
- Power connector and identification markings.
- Mounting holes and soldered nuts.
- PCB model and revision markings.
- Component clearance and attachment details.

Place dimensional scales in the same plane as the feature
being photographed.

Preserve original photographs privately. Remove personal
information, unique serial numbers, and unnecessary metadata
from publication copies.

Photographic estimates shall be identified as estimates.

## Measurement Record

| Field | Value |
|---|---|
| Specimen ID | Unknown |
| Feature ID | Unknown |
| Measurement description | Unknown |
| Reading 1 (mm) | Unknown |
| Reading 2 (mm) | Unknown |
| Reading 3 (mm) | Unknown |
| Reported value (mm) | Unknown |
| Estimated uncertainty (mm) | Unknown |
| Instrument | Unknown |
| Measurement method | Unknown |
| Photograph reference | Unknown |
| Evidence classification | Unknown |
| Notes | Unknown |

## CAD Deliverables

The proposed deliverables are:

- Editable parametric CAD source.
- STEP model.
- Dimensioned mechanical drawings.
- PCB outline geometry.
- Mounting hole coordinates.
- Interposer location and orientation drawings.
- Component clearance envelopes.
- Supporting measurement records.

CAD geometry shall be traceable to physical measurements
or identified manufacturer documentation.

Approximate geometry shall be identified separately from
dimensionally validated geometry.

AI-generated geometry shall not be treated as independently
verified dimensional evidence.

## Validation Gates

### Gate 1 - Specimen identification

Confirm observed part numbers, PCB revisions, and accessories.

### Gate 2 - Mechanical measurements

Complete the measurement inventory and identify uncertainties.

### Gate 3 - Independent comparison

Compare measurements from separately acquired specimens.

Investigate discrepancies before consolidating dimensions.

### Gate 4 - CAD review

Verify model geometry against the measurement records.

Obtain contributor review before using CAD data for adapter
PCB layout.

### Gate 5 - Electrical research

Mechanical qualification does not establish electrical
compatibility, connector pin assignments, supply voltage,
power sequencing, or firmware requirements.

Electrical qualification requires a separate research procedure.

## References

- Dell Precision 7560 GPU service procedure:
  https://www.dell.com/support/resources/en-us/3dviewer/cb070007560002204b/how-to-replace-the-gpu-card-on-a-precision-7560

- Dell Precision 7760 service safety precautions:
  https://www.dell.com/support/manuals/en-us/precision-17-7760-laptop/precision_7760_sm/safety-precautions?guid=guid-b2bdc209-9b5e-4a10-833a-57e533b39712

- Neoconix FPC-to-board connector documentation:
  https://neoconix.com/fpc-to-board-connectors/

- Mitutoyo caliper specifications:
  https://www.mitutoyo.com/products/small-tool-instruments-and-data-management/calipers/digimatic-calipers/absolute-digimatic-caliper/

- FreeCAD:
  https://www.freecad.org/

- Related adapter development:
  https://github.com/wszeto9/DGFF-GPU-Adapter/issues/1

## Acknowledgments

Thanks to wszeto9 for identifying the mechanical information
needed to advance the adapter design and for independently
acquiring a reference GPU module.

This procedure is intended to evolve through community
review, physical measurement, and reproducible evidence.
