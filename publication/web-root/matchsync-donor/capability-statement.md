# Capability Statement - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Capability Statement**

## Capability Statement

# Capability Statement

The [NMDP Donor API Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md) describes the NMDP Donor API as built. The API is one `GET` endpoint. It does not offer FHIR read or per-resource search interactions. See the [full generated Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md) for the machine-readable definition.

## Server Summary

| | |
| :--- | :--- |
| FHIR Version | 4.0.1 (R4) |
| Supported Formats | JSON (`application/fhir+json`) |
| Mode | Server |
| Kind | Requirements |

## Request

The caller sends exactly one of these query parameters:

| | | |
| :--- | :--- | :--- |
| `grid` | token | Donor GRID. Returns the donor, its Observations and its authorized orders. |
| `cbuid` | token | CBU source ID. Returns the CBU, its Observations and its authorized orders. Cannot be combined with`grid`. |
| `rid` | token | Recipient ID. Returns the recipient, plus each associated donor and CBU that has an authorized order, with their Observations and orders. Takes precedence over`grid`and`cbuid`. |

## Response

A successful response is a `Bundle` of type `collection`. Entries have `urn:uuid` `fullUrl` values, and Observations and ServiceRequests point to Patients through those values. Resources are listed in this order:

* `grid`: the donor Patient, its Observations, then its ServiceRequests
* `cbuid`: the CBU Patient, its Observations, then its ServiceRequests
* `rid`: the recipient Patient, then each associated subject's Patient and Observations, then all ServiceRequests

Donor and CBU data are returned only when the caller's transplant center has at least one authorized order for the subject, whatever the order status. Otherwise the API returns a 200 with an empty Bundle (`entry: []`). That response is identical to the one for an unknown subject, so a caller cannot tell the two apart.

## Supported Resources

### Patient

| | |
| :--- | :--- |
| [`NMDPDonorPatient`](StructureDefinition-nmdp-donor-patient.md) | A donor |
| [`NMDPCBUPatient`](StructureDefinition-nmdp-cbu-patient.md) | A CBU |
| [`NMDPRecipientPatient`](StructureDefinition-nmdp-recipient-patient.md) | The recipient (`rid`only) |

### Observation

Returned only inside the Bundle. There is no read or search interaction.

| | |
| :--- | :--- |
| [`NMDPABORhObservation`](StructureDefinition-nmdp-abo-rh-observation.md) | ABO and Rh group |
| [`NMDPCMVObservation`](StructureDefinition-nmdp-cmv-observation.md) | CMV IgG antibody |
| [`NMDPBodyWeightObservation`](StructureDefinition-nmdp-body-weight-observation.md) | Body weight in kg |
| [`NMDPHLAGenotype`](StructureDefinition-nmdp-hla-genotype.md) | One per HLA locus present |
| [`NMDPHemoglobinopathyObservation`](StructureDefinition-nmdp-hemoglobinopathy-observation.md) | CBU hemoglobinopathy screening |

An Observation is omitted when its source value is missing, nil, unmapped, or (for weight) zero.

### ServiceRequest

Returned only inside the Bundle, filtered to orders the caller's transplant center is authorized to see.

| | |
| :--- | :--- |
| [`NMDPDonorOrder`](StructureDefinition-nmdp-donor-order.md) | Donor confirmatory typing orders |
| [`NMDPCBUOrder`](StructureDefinition-nmdp-cbu-order.md) | CBU orders |

## Errors

Errors are returned as an `OperationOutcome` with the HTTP status of the failure.

| | |
| :--- | :--- |
| 400 | None of`rid`,`grid`or`cbuid`was sent, or`grid`and`cbuid`were sent together |
| 403 | The token has no transplant-center read role |
| 502 / 503 | An upstream dependency failed (for example the business-party directory) |

## Security

The API requires an OAuth 2.0 bearer token. The token's `matchsync_donor_detail_authz_cc` claim must hold at least one role of the form `l2_role_matchsync_donor_tc_<TC>_detail_read`. A token with several such roles is authorized for each of those transplant centers. See [Connecting to the Donor API](connecting-to-the-donor-api.md) and [Security and Privacy](security-and-privacy.md).

