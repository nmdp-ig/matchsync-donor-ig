# ADR-0007: Donor API is the source of truth; Patient profiles extend base Patient

**Status:** Accepted (supersedes ADR-0005)  
**Date:** 2026-12-01

## Context

The IG describes the NMDP Donor API (`donor-service`). A review of the API code against the IG found that the IG had drifted from what the API returns. The decision is that the API is the source of truth, and the IG follows it.

ADR-0005 made `NMDPDonorPatient` extend `USCorePatientProfile`. US Core 6.1.0 requires `Patient.name` (1..*) and `Patient.identifier` (1..*). The Donor API never returns a name. It also returns no identifier at all for donors and CBUs that come back as associated subjects on the `rid` path, and no `gender` or `birthDate` when the source value is missing or unmapped. A profile cannot loosen a cardinality it inherits, so no response from the API can conform to a US Core parent.

## Decision

`NMDPDonorPatient`, `NMDPCBUPatient` and `NMDPRecipientPatient` extend base `Patient`.

The US Core Race and Ethnicity extensions are kept. The profiles add them as extensions (slices `race` and `ethnicity`), and the `hl7.fhir.us.core: 6.1.0` dependency stays for that reason. The API emits both extensions in the US Core shape (`ombCategory` coding plus `text`).

## Consequences

- API responses can conform to the IG profiles.
- The IG no longer claims US Core Patient conformance. Consumers that need it must add a name and identifiers themselves.
- The `address` and `telecom` must-support concerns raised in ADR-0005 no longer apply.
- If the API starts returning a name, address or telecom, revisit this decision.

## Other alignment decisions made with this ADR

These follow from "the API is the source of truth" and are recorded here so they are not undone by accident:

- Extension URLs are `http://fhir.nmdp.org/StructureDefinition/donor-status` and `.../cbu-status` (the namespace in ADR-0002), set explicitly with `^url`.
- Identifier systems use `http://nmdp.org/identifier/...`, as the API emits them. This overrides the `terminology.nmdp.org` identifier namespace in ADR-0002 for identifiers.
- Order type codes are the ESB `serviceCode` (`CT`, and others as-is), in `http://fhir.nmdp.org/CodeSystem/order-type`.
- Donor and CBU status values are the lowercase strings the API emits.
- Profiles and resources the API does not return were removed: Organization, Specimen, Hemoglobin Observation and IDM Order. The CBU hemoglobinopathy screening Observation was added.
