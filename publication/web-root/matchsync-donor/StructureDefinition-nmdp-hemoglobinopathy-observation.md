# NMDP Hemoglobinopathy Screening Observation - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Hemoglobinopathy Screening Observation**

## Resource Profile: NMDP Hemoglobinopathy Screening Observation 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hemoglobinopathy-observation | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:NMDPHemoglobinopathyObservation |

 
A CBU's hemoglobinopathy screening result. There is no LOINC code for this categorical result, so both Observation.code and the value use the NMDP hemoglobinopathy screening code system. 
For ESB code D (Not Done) the API returns status cancelled with dataAbsentReason not-performed and no value. For U (Unknown) it returns status final with dataAbsentReason unknown and no value. All other codes, including CD and NC, are returned as valueCodeableConcept. 

**Usages:**

* Examples for this Profile: [Observation/ExampleCBUHemoglobinopathy](Observation-ExampleCBUHemoglobinopathy.md)
* CapabilityStatements using this Profile: [NMDP Donor API Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/nmdp.fhir.donor-patient|current/StructureDefinition/StructureDefinition-nmdp-hemoglobinopathy-observation.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-nmdp-hemoglobinopathy-observation.csv), [Excel](StructureDefinition-nmdp-hemoglobinopathy-observation.xlsx), [Schematron](StructureDefinition-nmdp-hemoglobinopathy-observation.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "nmdp-hemoglobinopathy-observation",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hemoglobinopathy-observation",
  "version" : "0.1.0",
  "name" : "NMDPHemoglobinopathyObservation",
  "title" : "NMDP Hemoglobinopathy Screening Observation",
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
  "description" : "A CBU's hemoglobinopathy screening result. There is no LOINC code for this categorical result, so both\nObservation.code and the value use the NMDP hemoglobinopathy screening code system.\n\nFor ESB code D (Not Done) the API returns status cancelled with dataAbsentReason not-performed and no value. For U\n(Unknown) it returns status final with dataAbsentReason unknown and no value. All other codes, including CD and NC,\nare returned as valueCodeableConcept.",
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
    "identity" : "sct-concept",
    "uri" : "http://snomed.info/conceptdomain",
    "name" : "SNOMED CT Concept Domain Binding"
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
    "identity" : "sct-attr",
    "uri" : "http://snomed.org/attributebinding",
    "name" : "SNOMED CT Attribute Binding"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Observation",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Observation",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Observation",
      "path" : "Observation"
    },
    {
      "id" : "Observation.status",
      "path" : "Observation.status",
      "mustSupport" : true
    },
    {
      "id" : "Observation.code",
      "path" : "Observation.code",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code",
          "code" : "hemoglobinopathy-screening",
          "display" : "Hemoglobinopathy screening"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Observation.subject",
      "path" : "Observation.subject",
      "short" : "The CBU this result belongs to",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.value[x]",
      "path" : "Observation.value[x]",
      "short" : "Screening result",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://fhir.nmdp.org/ig/donor-patient/ValueSet/nmdp-hemoglobinopathy-screening-vs"
      }
    },
    {
      "id" : "Observation.dataAbsentReason",
      "path" : "Observation.dataAbsentReason",
      "short" : "not-performed (code D) or unknown (code U)",
      "mustSupport" : true
    }]
  }
}

```
