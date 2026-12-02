# NMDP Donor Order - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Donor Order**

## Resource Profile: NMDP Donor Order 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-order | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:NMDPDonorOrder |

 
A donor order, returned as a ServiceRequest. The API emits a donor ServiceRequest only for an order whose customer order has a line item with serviceCode CT (Confirmatory Typing). 
ServiceRequest.performer references the donor Patient. On the `grid` path the recipient is not in the Bundle, so ServiceRequest.subject is a logical reference: type Patient with an identifier under the recipient-guid system. If the order has no recipientGuid, the subject is the donor Patient and performer is omitted. On the `rid` path both subject and performer are literal references to Patients in the Bundle. 

**Usages:**

* Examples for this Profile: [ServiceRequest/ExampleDonorOrder](ServiceRequest-ExampleDonorOrder.md)
* CapabilityStatements using this Profile: [NMDP Donor API Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/nmdp.fhir.donor-patient|current/StructureDefinition/StructureDefinition-nmdp-donor-order.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-nmdp-donor-order.csv), [Excel](StructureDefinition-nmdp-donor-order.xlsx), [Schematron](StructureDefinition-nmdp-donor-order.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "nmdp-donor-order",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-order",
  "version" : "0.1.0",
  "name" : "NMDPDonorOrder",
  "title" : "NMDP Donor Order",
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
  "description" : "A donor order, returned as a ServiceRequest. The API emits a donor ServiceRequest only for an order\nwhose customer order has a line item with serviceCode CT (Confirmatory Typing).\n\nServiceRequest.performer references the donor Patient. On the `grid` path the recipient is not in the Bundle, so\nServiceRequest.subject is a logical reference: type Patient with an identifier under the recipient-guid system. If\nthe order has no recipientGuid, the subject is the donor Patient and performer is omitted. On the `rid` path both\nsubject and performer are literal references to Patients in the Bundle.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "quick",
    "uri" : "http://siframework.org/cqf",
    "name" : "Quality Improvement and Clinical Knowledge (QUICK)"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "ServiceRequest",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/ServiceRequest",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "ServiceRequest",
      "path" : "ServiceRequest"
    },
    {
      "id" : "ServiceRequest.identifier",
      "path" : "ServiceRequest.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.identifier:matchsourceOrder",
      "path" : "ServiceRequest.identifier",
      "sliceName" : "matchsourceOrder",
      "short" : "MatchSource order number",
      "definition" : "The order number from the customer order header (or the fulfillment header when absent). Omitted if neither is present. System: http://nmdp.org/identifier/matchsource-order",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.identifier:matchsourceOrder.system",
      "path" : "ServiceRequest.identifier.system",
      "min" : 1,
      "patternUri" : "http://nmdp.org/identifier/matchsource-order"
    },
    {
      "id" : "ServiceRequest.identifier:matchsourceOrder.value",
      "path" : "ServiceRequest.identifier.value",
      "min" : 1
    },
    {
      "id" : "ServiceRequest.status",
      "path" : "ServiceRequest.status",
      "patternCode" : "active"
    },
    {
      "id" : "ServiceRequest.intent",
      "path" : "ServiceRequest.intent",
      "patternCode" : "order"
    },
    {
      "id" : "ServiceRequest.code",
      "path" : "ServiceRequest.code",
      "short" : "Confirmatory Typing (serviceCode CT)",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.nmdp.org/CodeSystem/order-type",
          "code" : "CT",
          "display" : "Confirmatory Typing"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.subject",
      "path" : "ServiceRequest.subject",
      "short" : "The recipient, or the donor when the order has no recipientGuid",
      "definition" : "On the grid path, a logical reference to the recipient: type Patient, identifier under http://nmdp.org/identifier/recipient-guid. On the rid path, a literal reference to the recipient Patient in the Bundle. If the order carries no recipientGuid, the donor Patient.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.occurrence[x]",
      "path" : "ServiceRequest.occurrence[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "ServiceRequest.occurrence[x]:occurrenceDateTime",
      "path" : "ServiceRequest.occurrence[x]",
      "sliceName" : "occurrenceDateTime",
      "short" : "Completion date (earliest TB tracking date)",
      "definition" : "The earliest fulfillment order tracking date whose serviceCode is TB. Date only (YYYY-MM-DD). Omitted if no TB tracking date exists.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }],
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.authoredOn",
      "path" : "ServiceRequest.authoredOn",
      "short" : "Order open date",
      "definition" : "The customer order's open date, falling back to its entry date. Date only (YYYY-MM-DD). Omitted if neither is present.",
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.performer",
      "path" : "ServiceRequest.performer",
      "short" : "The donor Patient",
      "definition" : "The donor Patient this order is for. Omitted when the donor is already the subject.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Patient"]
      }],
      "mustSupport" : true
    }]
  }
}

```
