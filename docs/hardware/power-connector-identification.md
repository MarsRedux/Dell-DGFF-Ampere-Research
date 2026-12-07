# DGFF Power Connector Identification

Version: 0.1.0
Date: 2026-12-07
Status: Manufacturer-supported component identification; physical and electrical validation pending.

## Purpose

This document records the identification of a Bellwether power
connector family relevant to Dell DGFF GPU module research.

The objective is to establish reliable component references,
reduce unnecessary donor hardware disassembly, and support
future mechanical and electrical characterization.

This document is not a validated electrical specification,
wiring guide, or completed adapter design.

## Acknowledgments

Special thanks to [wszeto9](https://github.com/wszeto9) for
initially identifying the board-side power connector and for
continuing research into DGFF desktop adapter development.

We also sincerely thank Bellwether Electronic Corp. and its
engineering team for helping identify the corresponding
connector components and directing our research toward
manufacturer documentation.

Their assistance has substantially reduced the uncertainty
surrounding component identification.

This independent research project is not sponsored, endorsed,
or formally affiliated with Bellwether or Dell Technologies.

## Identified Components

| Component | Manufacturer | Part Number | Evidence |
|---|---|---|---|
| Board-side power receptacle | Bellwether | 80252-0521 | Manufacturer-supported identification |
| Wire-side plug housing | Bellwether | 80253-0500 | Manufacturer-documented |
| Wire-side crimp terminal | Bellwether | 80190-102* | Manufacturer-documented family; exact suffix unresolved |

The identified housing and receptacle belong to corresponding
mating connector families.

The exact terminal plating variant used in Dell production
cable assemblies has not been established.

Manufacturer identification of a connector does not establish
its use across every DGFF module, PCB revision, or workstation.

Physical confirmation against independently acquired research
specimens remains necessary.

## Public Manufacturer Specifications

The following values are derived exclusively from publicly
accessible Bellwether product catalog entries.

| Parameter | 80252-0521 Receptacle | 80253-0500 Housing | 80190-102* Terminal |
|---|---|---|---|
| Component type | Board receptacle | Wire-side housing | Power crimp terminal |
| Circuit count | 5 | 5 | Individual terminal |
| Contact pitch | 1.50 mm | 1.50 mm | Not applicable |
| Catalog current rating | 4.0 A | 3.5 A | 4.5 A |
| Catalog operating voltage | 30 V | 30 V | 30 V |
| Mating height | 2.00 mm | 2.00 mm | Not applicable |
| Supported wire gauge | Not applicable | See terminal specification | 24-28 AWG |
| Contact material | Copper alloy | Copper alloy mating terminal | Copper alloy |

These are component catalog values, not experimentally
verified operating limits for a complete DGFF cable assembly.

Bellwether identifies its online specifications as reference
information subject to change. Consult the manufacturer
for application-specific requirements.

## Part Number and Plating Variants

The board-side connector belongs to the 80252-052 family.

Bellwether's public catalog identifies the final digit as a
contact plating variant.

The suffix 1 identifies the gold-flash contact finish.

The exact plating variant of the production wire-side crimp
terminal remains unresolved.

Do not assume that every plating variant is interchangeable
for a particular electrical or environmental application.

## Documentation Access

Manufacturer drawings and CAD resources should be obtained
directly from Bellwether.

Third-party contributors are encouraged to consult the official
product pages or contact Bellwether through its website when
additional technical documentation is required.

This repository does not redistribute proprietary manufacturer
drawings, CAD files, or private correspondence.

The licenses governing original project documentation do not
extend to third-party manufacturer materials.

No permission to redistribute proprietary CAD geometry or
derivative models incorporating that geometry is assumed.

## Physical Validation

The following items remain subject to direct specimen
inspection and measurement:

- Connector identification markings.
- Connector body dimensions and orientation.
- PCB attachment and retention features.
- Receptacle position relative to PCB reference datums.
- Mating plug and cable assembly geometry.
- Compatibility with the independently acquired T1200 modules.
- Differences between DGFF module revisions.
- Actual Dell production cable assembly identification.

The proposed measurement methodology is documented in the
[Mechanical Characterization Protocol](mechanical-characterization-protocol.md).

No physical compatibility result is established by this
document.

## Electrical Limitations

The identified connector family does not establish:

- GPU connector pin assignments.
- Required GPU input supply voltage.
- Ground and power contact allocation.
- Presence or absence of sense or control signals.
- Actual operating current through individual contacts.
- Applicable assembly-level current derating.
- Transient current requirements.
- Power sequencing requirements.
- Host initialization dependencies.

The listed 30 V connector rating is not evidence that a DGFF
GPU requires a 30 V supply.

Similarly, software-reported GPU power limits do not establish
the electrical requirements of this connector.

The receptacle, housing, and terminal have different catalog
current ratings. These ratings must not be added or multiplied
by the number of positions to infer safe assembly capacity.

No energized testing or experimental wiring should be
performed solely on the basis of this identification.

Electrical characterization and independent engineering
review remain necessary.

## Procurement Status

Manufacturer sample availability is under investigation.

At the time of publication:

- Sample shipment has not been confirmed.
- Sample quantities have not been confirmed.
- Shipping arrangements remain pending.
- Commercial small-quantity availability remains unverified.
- The exact terminal plating variant remains unresolved.

No supplier inventory or delivery commitment is implied.

## Evidence Status

| Research Item | Status |
|---|---|
| Board-side connector manufacturer | Manufacturer-supported |
| Board-side connector part number | Manufacturer-supported |
| Corresponding mating housing | Documented |
| Crimp terminal family | Documented |
| Exact crimp terminal variant | Unknown |
| Public catalog specifications | Documented |
| Physical specimen confirmation | Pending |
| Production cable identification | Pending |
| Sample procurement | Pending |
| Electrical pinout | Unknown |
| GPU supply voltage requirements | Unknown |
| Complete connector assembly capacity | Unknown |
| Cross-generation interchangeability | Unknown |
| Desktop adapter validation | Not demonstrated |

Manufacturer-supported and documented findings are not
equivalent to independent experimental verification.

## Public References

Manufacturer product catalog entries reviewed on 2026-12-07:

1. [Bellwether 80252-052 Series - Board Receptacle](https://www.bellwether-corp.com/en/product/compare_show.aspx?detail=4382&num=1216)

2. [Bellwether 80253-0500 - Mating Plug Housing](https://www.bellwether-corp.com/en/product/compare_show.aspx?detail=4488&num=1217)

3. [Bellwether 80190-102 Series - Power Crimp Terminal](https://www.bellwether-corp.com/en/product/compare_show.aspx?detail=4360&num=1215)

4. [Bellwether MagicShark Terminal Product Family](https://www.bellwether-corp.com/en/product/show.aspx?num=1215)

5. [Bellwether Official Website](https://www.bellwether-corp.com/)

## Related Research

- [DGFF GPU Adapter - wszeto9](https://github.com/wszeto9/DGFF-GPU-Adapter)
- [Original Adapter Research Discussion](https://github.com/wszeto9/DGFF-GPU-Adapter/issues/1)
- [DGFF Hardware Compatibility Matrix](compatibility-matrix.md)
- [Mechanical Characterization Protocol](mechanical-characterization-protocol.md)
- [Precision 7760 Reference Baseline](../platforms/precision-7760/baseline.md)
- [Existing Research and Technical References](../references/existing-research.md)

## Revision History

| Version | Date | Description |
|---|---|---|
| 0.1.0 | 2026-12-07 | Initial manufacturer-supported connector identification, public references, procurement status, and research limitations |
