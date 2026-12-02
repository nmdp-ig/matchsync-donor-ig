# Example Donor CT Order (grid path) - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Donor CT Order (grid path)**

## Example ServiceRequest: Example Donor CT Order (grid path)

Profile: [NMDP Donor Order](StructureDefinition-nmdp-donor-order.md)

**identifier**: `http://nmdp.org/identifier/matchsource-order`/MS-ORD-2026-44321

**status**: Active

**intent**: Order

**code**: Confirmatory Typing

**subject**: Identifier: `http://nmdp.org/identifier/recipient-guid`/0f2c4b0e8a1d4c6f9d3e5a7b1c2d3e4f

**occurrence**: 2026-07-20

**authoredOn**: 2026-07-01

**performer**: [Anonymous Patient Male, DoB: 1985-03-15 ( http://nmdp.org/identifier/grid#6939DKM001392612726)](Patient-ExampleNMDPDonor.md)



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "ExampleDonorOrder",
  "meta" : {
    "profile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-order"]
  },
  "identifier" : [{
    "system" : "http://nmdp.org/identifier/matchsource-order",
    "value" : "MS-ORD-2026-44321"
  }],
  "status" : "active",
  "intent" : "order",
  "code" : {
    "coding" : [{
      "system" : "http://fhir.nmdp.org/CodeSystem/order-type",
      "code" : "CT",
      "display" : "Confirmatory Typing"
    }]
  },
  "subject" : {
    "type" : "Patient",
    "identifier" : {
      "system" : "http://nmdp.org/identifier/recipient-guid",
      "value" : "0f2c4b0e8a1d4c6f9d3e5a7b1c2d3e4f"
    }
  },
  "occurrenceDateTime" : "2026-07-20",
  "authoredOn" : "2026-07-01",
  "performer" : [{
    "reference" : "Patient/ExampleNMDPDonor"
  }]
}

```
