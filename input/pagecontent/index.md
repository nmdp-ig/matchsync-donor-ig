# NMDP Donor Patient Implementation Guide

This Implementation Guide defines the FHIR data contract of the NMDP (National Marrow Donor Program / Be The Match) Donor API. The API returns donor, cord blood unit (CBU) and recipient data, together with the orders a transplant center is authorized to see. The Donor API is the source of truth for this IG: the profiles describe what the API returns.

## How the API works

The API is a single `GET` endpoint. The caller sends exactly one of these query parameters:

| Parameter | Returns |
|-----------|---------|
| `grid` | The donor with that GRID, its Observations, and its authorized orders |
| `cbuid` | The CBU with that source ID, its Observations, and its authorized orders |
| `rid` | The recipient, plus each associated donor and CBU that has an authorized order, with their Observations and orders |

`rid` takes precedence over `grid` and `cbuid`. Sending `grid` and `cbuid` together is rejected with a 400.

The response is a FHIR `Bundle` of type `collection` whose entries are linked by `urn:uuid` `fullUrl` values. Donor and CBU data are returned only if the caller's transplant center has at least one authorized order for the subject. Otherwise the API returns a 200 with an empty Bundle, which is identical to the response for an unknown subject. Errors are returned as an `OperationOutcome`. See [Capability Statement](capability-statement.html) and [Security and Privacy](security-and-privacy.html).

## Scope

- **Donor** — date of birth, gender, race, ethnicity, ABO/Rh, CMV, weight, HLA, registry status
- **CBU** — date of birth, gender, race, ethnicity, ABO/Rh, CMV, weight, HLA, hemoglobinopathy screening, registry status
- **Recipient** — enterprise ID, RID, local ID, date of birth, gender
- **Orders** — donor confirmatory typing orders and CBU orders, as `ServiceRequest`

The API does not return names, addresses, contact details, organizations or specimens.

## Profiles

| Profile | Base Resource | Description |
|---------|--------------|-------------|
| [NMDPDonorPatient](StructureDefinition-nmdp-donor-patient.html) | Patient | A donor |
| [NMDPCBUPatient](StructureDefinition-nmdp-cbu-patient.html) | Patient | A cord blood unit |
| [NMDPRecipientPatient](StructureDefinition-nmdp-recipient-patient.html) | Patient | The recipient (rid path only) |
| [NMDPABORhObservation](StructureDefinition-nmdp-abo-rh-observation.html) | Observation | ABO and Rh group |
| [NMDPCMVObservation](StructureDefinition-nmdp-cmv-observation.html) | Observation | CMV IgG antibody |
| [NMDPBodyWeightObservation](StructureDefinition-nmdp-body-weight-observation.html) | Observation | Body weight in kg |
| [NMDPHLAGenotype](StructureDefinition-nmdp-hla-genotype.html) | Observation | HLA genotype for one locus |
| [NMDPHemoglobinopathyObservation](StructureDefinition-nmdp-hemoglobinopathy-observation.html) | Observation | CBU hemoglobinopathy screening |
| [NMDPDonorOrder](StructureDefinition-nmdp-donor-order.html) | ServiceRequest | A donor order (confirmatory typing) |
| [NMDPCBUOrder](StructureDefinition-nmdp-cbu-order.html) | ServiceRequest | A CBU order |

## Extensions

| Extension | Context | Description |
|-----------|---------|-------------|
| [DonorStatus](StructureDefinition-donor-status.html) | Patient | The registry status of a donor |
| [CBUStatus](StructureDefinition-cbu-status.html) | Patient | The registry status of a CBU |

## Dependencies

This IG depends on:

- [FHIR R4 (4.0.1)](http://hl7.org/fhir/R4/)
- [US Core 6.1.0](http://hl7.org/fhir/us/core/STU6.1/), for the Race and Ethnicity extensions only
