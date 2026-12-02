# NMDP Donor Status - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Donor Status**

## CodeSystem: NMDP Donor Status 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/CodeSystem/donor-status | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:NMDPDonorStatusCS |

 
Registry status values emitted by the Donor API for donors and CBUs. The API maps the ESB nmdpRegistryStatusCode to these lowercase strings (AV, AC, TU, DE, NA). In API payloads the value is conveyed as a valueString on the donor-status (or cbu-status) extension. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [NMDP Donor Status ValueSet](ValueSet-nmdp-donor-status-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "nmdp-donor-status",
  "url" : "http://fhir.nmdp.org/CodeSystem/donor-status",
  "version" : "0.1.0",
  "name" : "NMDPDonorStatusCS",
  "title" : "NMDP Donor Status",
  "status" : "draft",
  "date" : "2026-12-02T22:28:59+00:00",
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
  "description" : "Registry status values emitted by the Donor API for donors and CBUs. The API maps the\nESB nmdpRegistryStatusCode to these lowercase strings (AV, AC, TU, DE, NA). In API payloads the\nvalue is conveyed as a valueString on the donor-status (or cbu-status) extension.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "available",
    "display" : "available",
    "definition" : "Donor or CBU is available for search and further workup (ESB code: AV)."
  },
  {
    "code" : "active",
    "display" : "active",
    "definition" : "Donor or CBU is active on a search for a specific patient (ESB code: AC)."
  },
  {
    "code" : "temporarily unavailable",
    "display" : "temporarily unavailable",
    "definition" : "Donor is temporarily unavailable (ESB code: TU)."
  },
  {
    "code" : "deleted",
    "display" : "deleted",
    "definition" : "Donor or CBU has been removed from the registry (ESB code: DE)."
  },
  {
    "code" : "not available",
    "display" : "not available",
    "definition" : "Donor or CBU is not available (ESB code: NA)."
  }]
}

```
