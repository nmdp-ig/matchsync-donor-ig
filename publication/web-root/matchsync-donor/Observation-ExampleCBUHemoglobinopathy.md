# Example CBU Hemoglobinopathy Screening Observation - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example CBU Hemoglobinopathy Screening Observation**

## Example Observation: Example CBU Hemoglobinopathy Screening Observation

Profile: [NMDP Hemoglobinopathy Screening Observation](StructureDefinition-nmdp-hemoglobinopathy-observation.md)

**status**: Final

**code**: Hemoglobinopathy screening

**subject**: [Anonymous Patient Female, DoB: 2018-04-15 ( http://nmdp.org/identifier/cbu-source-id#994344845)](Patient-ExampleCBUPatient.md)

**value**: Normal (Hb F and A present)



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "ExampleCBUHemoglobinopathy",
  "meta" : {
    "profile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hemoglobinopathy-observation"]
  },
  "status" : "final",
  "code" : {
    "coding" : [{
      "system" : "http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code",
      "code" : "hemoglobinopathy-screening",
      "display" : "Hemoglobinopathy screening"
    }]
  },
  "subject" : {
    "reference" : "Patient/ExampleCBUPatient"
  },
  "valueCodeableConcept" : {
    "coding" : [{
      "system" : "http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code",
      "code" : "NM",
      "display" : "Normal (Hb F and A present)"
    }],
    "text" : "Normal (Hb F and A present)"
  }
}

```
