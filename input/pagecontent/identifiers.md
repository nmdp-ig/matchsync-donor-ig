# Identifiers

This page describes the identifier systems the Donor API returns, where each appears, and its PHI sensitivity. All systems use the `http://nmdp.org/identifier/` namespace.

## Identifier systems by resource

### Donor Patient ([NMDPDonorPatient](StructureDefinition-nmdp-donor-patient.html))

| Identifier | System URI | Cardinality | Example Value | PHI Sensitivity |
|------------|-----------|-------------|---------------|-----------------|
| GRID | `http://nmdp.org/identifier/grid` | 0..1 (MS) | `6939DKM001392612726` | Direct identifier |
| Donor source ID | `http://nmdp.org/identifier/source-id` | 0..* (MS) | `9999999` | Indirect identifier |

On the `grid` path `Patient.id` is the GRID and the GRID identifier is returned. On the `rid` path an associated donor has the enterprise GUID as `Patient.id` and no identifier. A source ID is returned only when the ESB identifier has qualifier `1` and a business-partner GUID other than the sentinel value `f5a66cb513c143128c388adc51e2d531` (compared case-insensitively).

### CBU Patient ([NMDPCBUPatient](StructureDefinition-nmdp-cbu-patient.html))

| Identifier | System URI | Cardinality | Example Value | PHI Sensitivity |
|------------|-----------|-------------|---------------|-----------------|
| CBU source ID | `http://nmdp.org/identifier/cbu-source-id` | 0..1 (MS) | `994344845` | Indirect identifier |
| Source ID | `http://nmdp.org/identifier/source-id` | 0..* (MS) | | Indirect identifier |

On the `cbuid` path `Patient.id` is the CBU source ID and the same value is returned as the identifier. On the `rid` path an associated CBU has the enterprise GUID as `Patient.id` and no `cbu-source-id`. The source ID rule is the same as for donors.

### Recipient Patient ([NMDPRecipientPatient](StructureDefinition-nmdp-recipient-patient.html))

| Identifier | System URI | Cardinality | Example Value | PHI Sensitivity |
|------------|-----------|-------------|---------------|-----------------|
| RID | `http://nmdp.org/identifier/rid` | 0..1 (MS) | `7216153` | Re-identification number |
| Local ID | `http://nmdp.org/identifier/local-id` | 0..1 (MS) | `3228174` | Indirect identifier |

`Patient.id` is the recipient enterprise GUID. For recipients the sentinel rule is inverted. For an ESB identifier with qualifier `1`, the sentinel business-partner GUID gives the RID and any other GUID gives the local ID.

### Orders ([NMDPDonorOrder](StructureDefinition-nmdp-donor-order.html), [NMDPCBUOrder](StructureDefinition-nmdp-cbu-order.html))

| Identifier | System URI | Cardinality | Description |
|------------|-----------|-------------|-------------|
| MatchSource order number | `http://nmdp.org/identifier/matchsource-order` | 0..1 (MS) | The order number from the ESB order header |
| Recipient GUID (reference only) | `http://nmdp.org/identifier/recipient-guid` | n/a | Used inside `ServiceRequest.subject.identifier` for a logical recipient reference. It is not an identifier on a resource. |

## Other systems not returned by the API

The earlier `terminology.nmdp.org` identifier aliases (donor, cbu, recipient, order, hmlid, specimen), the CBU registry ID, the cord blood bank ID and the CIBMTR CRID were removed from this IG because the Donor API does not return them.

## PHI Sensitivity

Implementers **MUST** handle donor identifiers according to their PHI classification.

### Indirect Identifier: source IDs

The Donor source ID (`source-id`) and CBU source ID (`cbu-source-id`) are indirect identifiers. On their own they do not identify an individual. Combined with demographic information they become Protected Health Information (PHI) under HIPAA.

- On its own: not PHI
- Combined with demographics: PHI
- Access control: standard system-level access controls

### Direct Identifier: GRID

The GRID is a direct patient identifier. It is globally unique to one individual and can re-identify a person across registries, so it is always PHI.

- Always PHI regardless of accompanying data
- Access control: requires appropriate authorization and audit logging
- Transmission: must be encrypted in transit and at rest

### Implementation Guidance

1. **Logging:** Never log GRID values in plain text. Source IDs may be logged for operational purposes but should be excluded from broadly accessible log aggregation.
2. **API responses:** Include identifiers only when the consumer has appropriate authorization.
3. **Storage:** Encrypt all identifier types at rest in production systems.
4. **De-identification:** When de-identifying data for research, remove the source IDs, GRID and RID or replace them with opaque tokens.