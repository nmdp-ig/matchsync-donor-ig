# NMDP Donor API Capability Statement - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Donor API Capability Statement**

## CapabilityStatement: NMDP Donor API Capability Statement (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/CapabilityStatement/NMDPDonorAPICapabilityStatement | *Version*:0.1.0 |
| Draft as of 2026-07-23 | *Computable Name*:NMDPDonorAPICapabilityStatement |

 
This CapabilityStatement describes the NMDP Donor API as built. A request carries exactly one of the query parameters rid, grid or cbuid (rid takes precedence). The response is a collection Bundle with the subject Patient and its Observations and ServiceRequests. Donor and CBU data are returned only when the caller's transplant center has at least one authorized order for the subject. Otherwise the response is a 200 with an empty Bundle. 

 [Raw OpenAPI-Swagger Definition file](NMDPDonorAPICapabilityStatement.openapi.json) | [Download](NMDPDonorAPICapabilityStatement.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "NMDPDonorAPICapabilityStatement",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/CapabilityStatement/NMDPDonorAPICapabilityStatement",
  "version" : "0.1.0",
  "name" : "NMDPDonorAPICapabilityStatement",
  "title" : "NMDP Donor API Capability Statement",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-07-23",
  "publisher" : "National Marrow Donor Program (NMDP)",
  "contact" : [{
    "name" : "National Marrow Donor Program (NMDP)",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.nmdp.org"
    },
    {
      "system" : "email",
      "value" : "fhir@nmdp.org"
    }]
  }],
  "description" : "This CapabilityStatement describes the NMDP Donor API as built. A request carries exactly one of the query parameters rid, grid or cbuid (rid takes precedence). The response is a collection Bundle with the subject Patient and its Observations and ServiceRequests. Donor and CBU data are returned only when the caller's transplant center has at least one authorized order for the subject. Otherwise the response is a 200 with an empty Bundle.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "kind" : "requirements",
  "fhirVersion" : "4.0.1",
  "format" : ["json"],
  "implementationGuide" : ["http://fhir.nmdp.org/ig/donor-patient/ImplementationGuide/nmdp.fhir.donor-patient"],
  "rest" : [{
    "mode" : "server",
    "documentation" : "The Donor API serves authorized transplant centers. Every request needs a valid transplant-center read role in the caller's token (otherwise 403). Responses use application/fhir+json. Errors are returned as an OperationOutcome: 400 when no id parameter is sent (or grid and cbuid are combined), 403 without a transplant-center role, and 502 or 503 when an upstream dependency fails.",
    "resource" : [{
      "type" : "Patient",
      "supportedProfile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient",
      "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-patient",
      "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-recipient-patient"],
      "documentation" : "Returned as the first entries of the Bundle. grid returns the donor, cbuid returns the CBU, and rid returns the recipient followed by each associated donor and CBU.",
      "interaction" : [{
        "code" : "search-type"
      }],
      "searchParam" : [{
        "name" : "grid",
        "type" : "token",
        "documentation" : "Donor GRID. Returns the donor Patient, its Observations and its authorized orders."
      },
      {
        "name" : "cbuid",
        "type" : "token",
        "documentation" : "CBU source ID. Returns the CBU Patient, its Observations and its authorized orders. Cannot be combined with grid."
      },
      {
        "name" : "rid",
        "type" : "token",
        "documentation" : "Recipient ID. Returns the recipient Patient plus each associated donor and CBU that has an authorized order, with their Observations and orders. Takes precedence over grid and cbuid."
      }]
    },
    {
      "type" : "Observation",
      "supportedProfile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-abo-rh-observation",
      "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cmv-observation",
      "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-body-weight-observation",
      "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hla-genotype",
      "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hemoglobinopathy-observation"],
      "documentation" : "Returned only inside the Bundle. There is no read or search interaction for Observation."
    },
    {
      "type" : "ServiceRequest",
      "supportedProfile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-order",
      "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-order"],
      "documentation" : "Returned only inside the Bundle, filtered to orders the caller's transplant center is authorized to see. There is no read or search interaction for ServiceRequest."
    }]
  }]
}

```
