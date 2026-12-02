# Example CBU Order (rid path) - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example CBU Order (rid path)**

## Example ServiceRequest: Example CBU Order (rid path)

Profile: [NMDP CBU Order](StructureDefinition-nmdp-cbu-order.md)

**identifier**: `http://nmdp.org/identifier/matchsource-order`/MS-ORD-2026-99887

**status**: Active

**intent**: Order

**code**: FSRCH

**subject**: [Anonymous Patient Female, DoB: 1975-06-20 ( http://nmdp.org/identifier/rid#7216153)](Patient-ExampleRecipientPatient.md)

**occurrence**: 2026-08-10

**authoredOn**: 2026-08-01

**performer**: [Anonymous Patient Female, DoB: 2018-04-15 ( http://nmdp.org/identifier/cbu-source-id#994344845)](Patient-ExampleCBUPatient.md)



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "ExampleCBUOrder",
  "meta" : {
    "profile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-order"]
  },
  "identifier" : [{
    "system" : "http://nmdp.org/identifier/matchsource-order",
    "value" : "MS-ORD-2026-99887"
  }],
  "status" : "active",
  "intent" : "order",
  "code" : {
    "coding" : [{
      "system" : "http://fhir.nmdp.org/CodeSystem/order-type",
      "code" : "FSRCH",
      "display" : "FSRCH"
    }]
  },
  "subject" : {
    "reference" : "Patient/ExampleRecipientPatient"
  },
  "occurrenceDateTime" : "2026-08-10",
  "authoredOn" : "2026-08-01",
  "performer" : [{
    "reference" : "Patient/ExampleCBUPatient"
  }]
}

```
