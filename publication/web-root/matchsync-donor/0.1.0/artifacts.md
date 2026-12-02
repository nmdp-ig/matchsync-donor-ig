# Artifacts Summary - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Artifacts Summary**

## Artifacts Summary

This page provides a list of the FHIR artifacts defined as part of this implementation guide.

### Behavior: Capability Statements 

The following artifacts define the specific capabilities that different types of systems are expected to have in order to comply with this implementation guide. Systems conforming to this implementation guide are expected to declare conformance to one or more of the following capability statements.

| | |
| :--- | :--- |
| [NMDP Donor API Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md) | Describes the capabilities of the NMDP Donor API. The API is a single GET endpoint selected by the rid, grid or cbuid query parameter. It returns a collection Bundle of Patient, Observation and ServiceRequest resources, or an OperationOutcome on error. |

### Structures: Resource Profiles 

These define constraints on FHIR resources for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [MatchSync Donor Patient](StructureDefinition-matchsync-donor-patient.md) | A minimal Patient profile used as the starting point for MatchSync donor data. |
| [NMDP ABO/Rh Observation](StructureDefinition-nmdp-abo-rh-observation.md) | An observation representing a donor or CBU's ABO and Rh blood group type. Uses LOINC 882-1 and valueCodeableConcept with codes from LOINC Answer List LL2972-9. |
| [NMDP Body Weight Observation](StructureDefinition-nmdp-body-weight-observation.md) | An observation representing a donor's body weight. Uses LOINC 29463-7 and valueQuantity in kg. |
| [NMDP CBU Order](StructureDefinition-nmdp-cbu-order.md) | A Cord Blood Unit (CBU) order, returned as a ServiceRequest. The API emits one ServiceRequest per order. ServiceRequest.code is the first non-blank serviceCode on the customer order line items (then the fulfillment order line items), returned as-is, so it is not limited to the codes in the NMDP Order Type code system.ServiceRequest.performer references the CBU Patient. The subject follows the same rules as the donor order: a logical recipient-guid reference on the `cbuid` path, or a literal Patient reference on the `rid` path. |
| [NMDP CMV Observation](StructureDefinition-nmdp-cmv-observation.md) | An observation representing a donor or CBU's CMV IgG antibody presence status. Uses LOINC 22244-8 and valueCodeableConcept with text-only values (Positive, Negative). |
| [NMDP Cord Blood Unit (CBU) Patient](StructureDefinition-nmdp-cbu-patient.md) | A Cord Blood Unit (CBU) in the NMDP registry, as returned by the Donor API. A CBU is not a real person. On the `cbuid` path the Patient.id is the CBU source ID and the same value is returned as the cbu-source-id identifier. On the `rid` path, associated CBUs are identified only by their enterprise GUID in Patient.id and carry no cbu-source-id. The API does not return a name, so this profile does not require one (see ADR-0007). |
| [NMDP Donor Order](StructureDefinition-nmdp-donor-order.md) | A donor order, returned as a ServiceRequest. The API emits a donor ServiceRequest only for an order whose customer order has a line item with serviceCode CT (Confirmatory Typing).ServiceRequest.performer references the donor Patient. On the `grid` path the recipient is not in the Bundle, so ServiceRequest.subject is a logical reference: type Patient with an identifier under the recipient-guid system. If the order has no recipientGuid, the subject is the donor Patient and performer is omitted. On the `rid` path both subject and performer are literal references to Patients in the Bundle. |
| [NMDP Donor Patient](StructureDefinition-nmdp-donor-patient.md) | A hematopoietic cell donor registered in the NMDP registry, as returned by the Donor API.On the `grid` path the Patient.id is the GRID and the GRID is returned as an identifier. On the `rid` path, associated donors are identified only by their enterprise GUID in Patient.id and carry no identifier. The API does not return a name, address or contact details, so this profile does not require them (see ADR-0007). |
| [NMDP HLA Genotype Observation](StructureDefinition-nmdp-hla-genotype.md) | A profile for HLA genotype observations. Each instance represents a genotype for a single HLA locus, expressed as a GL String built by the Donor API from the ESB preferred test result. The Observation.code uses a locus-specific LOINC code identifying which HLA gene was typed. |
| [NMDP Hemoglobinopathy Screening Observation](StructureDefinition-nmdp-hemoglobinopathy-observation.md) | A CBU's hemoglobinopathy screening result. There is no LOINC code for this categorical result, so both Observation.code and the value use the NMDP hemoglobinopathy screening code system.For ESB code D (Not Done) the API returns status cancelled with dataAbsentReason not-performed and no value. For U (Unknown) it returns status final with dataAbsentReason unknown and no value. All other codes, including CD and NC, are returned as valueCodeableConcept. |
| [NMDP Recipient Patient](StructureDefinition-nmdp-recipient-patient.md) | The transplant recipient, returned only on the `rid` path of the Donor API. The scope is deliberately small: id (the recipient enterprise GUID), identifiers, birthDate and gender. The API returns no recipient name, race, ethnicity, weight or HLA. |

### Structures: Extension Definitions 

These define constraints on FHIR data types for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [CBU Status](StructureDefinition-cbu-status.md) | The registry status of a Cord Blood Unit (CBU) in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string (e.g., 'available'). |
| [Donor Status](StructureDefinition-donor-status.md) | The registry status of a donor in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string: 'available', 'active', 'temporarily unavailable', 'deleted' or 'not available'. |

### Terminology: Value Sets 

These define sets of codes used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [ABO/Rh Blood Type Value Set](ValueSet-nmdp-abo-rh-type-vs.md) | LOINC Answer List LL2972-9 codes for ABO and Rh blood group types. |
| [GL String Code Value Set](ValueSet-nmdp-glstring-vs.md) | GL Strings from glstring.org as returned by the Donor API. Codes represent HLA genotypes in GL String format without a version prefix (e.g., HLA-A**02:RNFK or HLA-DRB1**03:UXPE+HLA-DRB1*04:UZPN). |
| [NMDP CMV Status Value Set](ValueSet-nmdp-cmv-status-vs.md) | Allowable text-based values for CMV IgG antibody presence status used in NMDP donor and CBU payloads. |
| [NMDP Donor Status ValueSet](ValueSet-nmdp-donor-status-vs.md) | All registry status values emitted by the Donor API (ESB codes AV, AC, TU, DE, NA). |
| [NMDP HLA Gene Name Value Set](ValueSet-nmdp-hla-gene-name-vs.md) | HLA gene names (HGNC IDs) for loci typed in NMDP donor operations. |
| [NMDP HLA Locus LOINC Value Set](ValueSet-nmdp-hla-locus-loinc-vs.md) | LOINC codes for HLA locus-specific high resolution typing observations used in NMDP donor and CBU payloads. |
| [NMDP Hemoglobinopathy Screening Value Set](ValueSet-nmdp-hemoglobinopathy-screening-vs.md) | Result values for the CBU hemoglobinopathy screening Observation. The D (Not Done) and U (Unknown) codes are never returned as a value. They are expressed as dataAbsentReason. |
| [NMDP Order Type Value Set](ValueSet-nmdp-order-type-vs.md) | Known order type codes from the NMDP Order Type code system. Bindings to this value set are extensible because the API can return other ESB serviceCode values. |

### Terminology: Code Systems 

These define new code systems used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [NMDP CMV Status Code System](CodeSystem-nmdp-cmv-status.md) | Text-based CMV IgG antibody presence values emitted by the Donor API for donors and CBUs. ESB cmvStatus N maps to Negative and P maps to Positive. Other ESB values are omitted. |
| [NMDP Donor Status](CodeSystem-nmdp-donor-status.md) | Registry status values emitted by the Donor API for donors and CBUs. The API maps the ESB nmdpRegistryStatusCode to these lowercase strings (AV, AC, TU, DE, NA). In API payloads the value is conveyed as a valueString on the donor-status (or cbu-status) extension. |
| [NMDP HLA Gene Name Code System](CodeSystem-nmdp-hla-gene-name.md) | HGNC Gene IDs for HLA loci used in donor typing. Subset of HGNC relevant to NMDP operations. |
| [NMDP Hemoglobinopathy Screening Code System](CodeSystem-nmdp-hemoglobinopathy-screening.md) | Hemoglobinopathy screening results for a Cord Blood Unit, taken from the ESB hemoglobinopathyScreeningCode. No standard terminology exists for this categorical result. The same system also holds the Observation.code, hemoglobinopathy-screening. |
| [NMDP Order Type Code System](CodeSystem-nmdp-order-type.md) | Order types for ServiceRequest.code, taken from the order-line serviceCode in the ESB order data. The code is always the serviceCode value itself. The only serviceCode with a defined display is CT. For any other serviceCode (for example FSRCH, TB, IDM) the API returns the code with the same value as its display. Because that set is open-ended, this code system is a fragment and lists only the confirmed entries. |

### Example: Example Instances 

These are example instances that show what data produced and consumed by systems conforming with this implementation guide might look like.

| | |
| :--- | :--- |
| [Example CBU Hemoglobinopathy Screening Observation](Observation-ExampleCBUHemoglobinopathy.md) | A normal hemoglobinopathy screening result (code NM) for a Cord Blood Unit. |
| [Example CBU Order (rid path)](ServiceRequest-ExampleCBUOrder.md) | An example CBU order returned on the rid path. Both the subject (recipient) and the performer (CBU) are literal references to Patients in the Bundle. The code is an ESB serviceCode returned as-is, with the code and display equal. |
| [Example CBU Patient](Patient-ExampleCBUPatient.md) | An example Cord Blood Unit (CBU) returned on the cbuid path. The API returns the CBU source ID as Patient.id and as the cbu-source-id identifier, with no name. |
| [Example Deleted Donor](Patient-ExampleDeceasedDonor.md) | A donor whose registry status is deleted (ESB code DE), demonstrating the donor-status extension. |
| [Example Donor ABO/Rh Observation](Observation-ExampleDonorABORh.md) | An example ABO/Rh blood group observation for a donor (O Positive). |
| [Example Donor Body Weight Observation](Observation-ExampleDonorBodyWeight.md) | An example body weight observation for a donor (82 kg). |
| [Example Donor CMV Observation](Observation-ExampleDonorCMV.md) | An example CMV IgG antibody observation for a donor (Negative). |
| [Example Donor CT Order (grid path)](ServiceRequest-ExampleDonorOrder.md) | An example confirmatory typing order returned on the grid path. The recipient is not in the Bundle, so the subject is a logical reference by recipient GUID. The performer is the donor. |
| [Example Donor Without Identifier (rid path)](Patient-ExampleDonorNoGrid.md) | An associated donor returned on the rid path. The API identifies it only by its enterprise GUID in Patient.id and returns no identifier. |
| [Example HLA-A Genotype](Observation-ExampleHLAGenotypeA.md) | An example HLA-A genotype observation showing a donor typed as HLA-A**02:01+HLA-A**03:01. |
| [Example HLA-B Genotype](Observation-ExampleHLAGenotypeB.md) | An example HLA-B genotype observation showing a donor typed as HLA-B**07:02+HLA-B**44:02. |
| [Example HLA-C Genotype](Observation-ExampleHLAGenotypeC.md) | An example HLA-C genotype observation showing a donor typed as HLA-C**07:01+HLA-C**05:01. |
| [Example HLA-DRB1 Genotype](Observation-ExampleHLAGenotypeDRB1.md) | An example HLA-DRB1 genotype observation showing a donor typed as HLA-DRB1**15:01+HLA-DRB1**03:01. |
| [Example MatchSync Donor Patient](Patient-ExampleMatchSyncDonorPatient.md) | A synthetic example patient used to demonstrate the starter profile. |
| [Example NMDP Donor](Patient-ExampleNMDPDonor.md) | An example donor returned on the grid path. The API returns the GRID as Patient.id and as an identifier, with no name. |
| [Example Recipient Patient](Patient-ExampleRecipientPatient.md) | An example recipient returned on the rid path. The API returns the recipient enterprise GUID as Patient.id, the RID and local ID as identifiers, birthDate and gender. It returns no name. |
| [Example Temporarily Unavailable Donor](Patient-ExampleDeferredDonor.md) | A donor who is temporarily unavailable (ESB code TU), with a source ID identifier alongside the GRID. |

