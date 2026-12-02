# NMDP CBU Order - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP CBU Order**

## Resource Profile: NMDP CBU Order 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-order | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:NMDPCBUOrder |

 
A Cord Blood Unit (CBU) order, returned as a ServiceRequest. The API emits one ServiceRequest per order. ServiceRequest.code is the first non-blank serviceCode on the customer order line items (then the fulfillment order line items), returned as-is, so it is not limited to the codes in the NMDP Order Type code system. 
ServiceRequest.performer references the CBU Patient. The subject follows the same rules as the donor order: a logical recipient-guid reference on the `cbuid` path, or a literal Patient reference on the `rid` path. 

**Usages:**

* Examples for this Profile: [ServiceRequest/ExampleCBUOrder](ServiceRequest-ExampleCBUOrder.md)
* CapabilityStatements using this Profile: [NMDP Donor API Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/nmdp.fhir.donor-patient|current/StructureDefinition/StructureDefinition-nmdp-cbu-order.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-nmdp-cbu-order.csv), [Excel](StructureDefinition-nmdp-cbu-order.xlsx), [Schematron](StructureDefinition-nmdp-cbu-order.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "nmdp-cbu-order",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-order",
  "version" : "0.1.0",
  "name" : "NMDPCBUOrder",
  "title" : "NMDP CBU Order",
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
  "description" : "A Cord Blood Unit (CBU) order, returned as a ServiceRequest. The API emits one ServiceRequest per\norder. ServiceRequest.code is the first non-blank serviceCode on the customer order line items (then the\nfulfillment order line items), returned as-is, so it is not limited to the codes in the NMDP Order Type code system.\n\nServiceRequest.performer references the CBU Patient. The subject follows the same rules as the donor order: a\nlogical recipient-guid reference on the `cbuid` path, or a literal Patient reference on the `rid` path.",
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
      "short" : "Order type (ESB serviceCode, returned as-is)",
      "definition" : "The first non-blank serviceCode on the order. The code and display are the same value unless a display is defined in the NMDP Order Type code system. Omitted if no serviceCode is present.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "http://fhir.nmdp.org/ig/donor-patient/ValueSet/nmdp-order-type-vs"
      }
    },
    {
      "id" : "ServiceRequest.subject",
      "path" : "ServiceRequest.subject",
      "short" : "The recipient, or the CBU when the order has no recipientGuid",
      "definition" : "On the cbuid path, a logical reference to the recipient: type Patient, identifier under http://nmdp.org/identifier/recipient-guid. On the rid path, a literal reference to the recipient Patient in the Bundle. If the order carries no recipientGuid, the CBU Patient.",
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
      "short" : "Earliest fulfillment tracking date",
      "definition" : "The earliest fulfillment order tracking date of any serviceCode. Date only (YYYY-MM-DD). Omitted if there is no tracking date.",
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
      "short" : "The CBU Patient",
      "definition" : "The CBU Patient this order is for. Omitted when the CBU is already the subject.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Patient"]
      }],
      "mustSupport" : true
    }]
  }
}

```
