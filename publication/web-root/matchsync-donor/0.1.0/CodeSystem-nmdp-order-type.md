# NMDP Order Type Code System - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Order Type Code System**

## CodeSystem: NMDP Order Type Code System 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/CodeSystem/order-type | *Version*:0.1.0 |
| Active as of 2026-12-02 | *Computable Name*:NMDPOrderTypeCS |

 
Order types for ServiceRequest.code, taken from the order-line serviceCode in the ESB order data. The code is always the serviceCode value itself. The only serviceCode with a defined display is CT. For any other serviceCode (for example FSRCH, TB, IDM) the API returns the code with the same value as its display. Because that set is open-ended, this code system is a fragment and lists only the confirmed entries. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [NMDP Order Type Value Set](ValueSet-nmdp-order-type-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "nmdp-order-type",
  "url" : "http://fhir.nmdp.org/CodeSystem/order-type",
  "version" : "0.1.0",
  "name" : "NMDPOrderTypeCS",
  "title" : "NMDP Order Type Code System",
  "status" : "active",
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
  "description" : "Order types for ServiceRequest.code, taken from the order-line serviceCode in the ESB order data.\nThe code is always the serviceCode value itself. The only serviceCode with a defined display is CT. For any other\nserviceCode (for example FSRCH, TB, IDM) the API returns the code with the same value as its display. Because\nthat set is open-ended, this code system is a fragment and lists only the confirmed entries.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "caseSensitive" : true,
  "content" : "fragment",
  "concept" : [{
    "code" : "CT",
    "display" : "Confirmatory Typing",
    "definition" : "Confirmatory typing order (ESB serviceCode CT)."
  }]
}

```
