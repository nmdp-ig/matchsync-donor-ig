Instance: NMDPDonorAPICapabilityStatement
InstanceOf: CapabilityStatement
Usage: #definition
Title: "NMDP Donor API Capability Statement"
Description: "Describes the capabilities of the NMDP Donor API. The API is a single GET endpoint selected by the rid, grid or cbuid query parameter. It returns a collection Bundle of Patient, Observation and ServiceRequest resources, or an OperationOutcome on error."
* url = "http://fhir.nmdp.org/ig/donor-patient/CapabilityStatement/NMDPDonorAPICapabilityStatement"
* version = "0.1.0"
* name = "NMDPDonorAPICapabilityStatement"
* title = "NMDP Donor API Capability Statement"
* status = #draft
* experimental = true
* date = "2026-07-23"
* publisher = "National Marrow Donor Program (NMDP)"
* description = "This CapabilityStatement describes the NMDP Donor API as built. A request carries exactly one of the query parameters rid, grid or cbuid (rid takes precedence). The response is a collection Bundle with the subject Patient and its Observations and ServiceRequests. Donor and CBU data are returned only when the caller's transplant center has at least one authorized order for the subject. Otherwise the response is a 200 with an empty Bundle."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* implementationGuide = "http://fhir.nmdp.org/ig/donor-patient/ImplementationGuide/nmdp.fhir.donor-patient"
* rest[0].mode = #server
* rest[0].documentation = "The Donor API serves authorized transplant centers. Every request needs a valid transplant-center read role in the caller's token (otherwise 403). Responses use application/fhir+json. Errors are returned as an OperationOutcome: 400 when no id parameter is sent (or grid and cbuid are combined), 403 without a transplant-center role, and 502 or 503 when an upstream dependency fails."
// Patient: the only searchable resource
* rest[0].resource[0].type = #Patient
* rest[0].resource[0].supportedProfile[0] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient"
* rest[0].resource[0].supportedProfile[1] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-patient"
* rest[0].resource[0].supportedProfile[2] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-recipient-patient"
* rest[0].resource[0].documentation = "Returned as the first entries of the Bundle. grid returns the donor, cbuid returns the CBU, and rid returns the recipient followed by each associated donor and CBU."
* rest[0].resource[0].interaction[0].code = #search-type
* rest[0].resource[0].searchParam[0].name = "grid"
* rest[0].resource[0].searchParam[0].type = #token
* rest[0].resource[0].searchParam[0].documentation = "Donor GRID. Returns the donor Patient, its Observations and its authorized orders."
* rest[0].resource[0].searchParam[1].name = "cbuid"
* rest[0].resource[0].searchParam[1].type = #token
* rest[0].resource[0].searchParam[1].documentation = "CBU source ID. Returns the CBU Patient, its Observations and its authorized orders. Cannot be combined with grid."
* rest[0].resource[0].searchParam[2].name = "rid"
* rest[0].resource[0].searchParam[2].type = #token
* rest[0].resource[0].searchParam[2].documentation = "Recipient ID. Returns the recipient Patient plus each associated donor and CBU that has an authorized order, with their Observations and orders. Takes precedence over grid and cbuid."
// Observation: returned only inside the Bundle
* rest[0].resource[1].type = #Observation
* rest[0].resource[1].supportedProfile[0] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-abo-rh-observation"
* rest[0].resource[1].supportedProfile[1] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cmv-observation"
* rest[0].resource[1].supportedProfile[2] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-body-weight-observation"
* rest[0].resource[1].supportedProfile[3] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hla-genotype"
* rest[0].resource[1].supportedProfile[4] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hemoglobinopathy-observation"
* rest[0].resource[1].documentation = "Returned only inside the Bundle. There is no read or search interaction for Observation."
// ServiceRequest: returned only inside the Bundle
* rest[0].resource[2].type = #ServiceRequest
* rest[0].resource[2].supportedProfile[0] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-order"
* rest[0].resource[2].supportedProfile[1] = "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-order"
* rest[0].resource[2].documentation = "Returned only inside the Bundle, filtered to orders the caller's transplant center is authorized to see. There is no read or search interaction for ServiceRequest."
