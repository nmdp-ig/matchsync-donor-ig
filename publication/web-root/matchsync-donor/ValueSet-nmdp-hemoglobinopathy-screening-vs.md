# NMDP Hemoglobinopathy Screening Value Set - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Hemoglobinopathy Screening Value Set**

## ValueSet: NMDP Hemoglobinopathy Screening Value Set 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/ValueSet/nmdp-hemoglobinopathy-screening-vs | *Version*:0.1.0 |
| Active as of 2026-12-02 | *Computable Name*:NMDPHemoglobinopathyScreeningVS |

 
Result values for the CBU hemoglobinopathy screening Observation. The D (Not Done) and U (Unknown) codes are never returned as a value. They are expressed as dataAbsentReason. 

 **References** 

* [NMDP Hemoglobinopathy Screening Observation](StructureDefinition-nmdp-hemoglobinopathy-observation.md)

### Logical Definition (CLD)

 

### Expansion

-------

 Explanation of the columns that may appear on this page: 

| | |
| :--- | :--- |
| Level | A few code lists that FHIR defines are hierarchical - each code is assigned a level. In this scheme, some codes are under other codes, and imply that the code they are under also applies |
| System | The source of the definition of the code (when the value set draws in codes defined elsewhere) |
| Code | The code (used as the code in the resource instance) |
| Display | The display (used in the*display*element of a[Coding](http://hl7.org/fhir/R4/datatypes.html#Coding)). If there is no display, implementers should not simply display the code, but map the concept into their application |
| Definition | An explanation of the meaning of the concept |
| Comments | Additional notes about how to use the code |



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "nmdp-hemoglobinopathy-screening-vs",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/ValueSet/nmdp-hemoglobinopathy-screening-vs",
  "version" : "0.1.0",
  "name" : "NMDPHemoglobinopathyScreeningVS",
  "title" : "NMDP Hemoglobinopathy Screening Value Set",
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
  "description" : "Result values for the CBU hemoglobinopathy screening Observation. The D (Not Done) and U (Unknown) codes are never returned as a value. They are expressed as dataAbsentReason.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code",
      "concept" : [{
        "code" : "NM"
      },
      {
        "code" : "HT"
      },
      {
        "code" : "H"
      },
      {
        "code" : "ASC"
      },
      {
        "code" : "ATT"
      },
      {
        "code" : "BTT"
      },
      {
        "code" : "SBT"
      },
      {
        "code" : "HD"
      },
      {
        "code" : "ASD"
      },
      {
        "code" : "MT"
      },
      {
        "code" : "CD"
      },
      {
        "code" : "NC"
      }]
    }]
  }
}

```
