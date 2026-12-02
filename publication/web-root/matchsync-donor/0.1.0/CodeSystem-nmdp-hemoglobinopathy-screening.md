# NMDP Hemoglobinopathy Screening Code System - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Hemoglobinopathy Screening Code System**

## CodeSystem: NMDP Hemoglobinopathy Screening Code System 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code | *Version*:0.1.0 |
| Active as of 2026-12-02 | *Computable Name*:NMDPHemoglobinopathyScreeningCS |

 
Hemoglobinopathy screening results for a Cord Blood Unit, taken from the ESB hemoglobinopathyScreeningCode. No standard terminology exists for this categorical result. The same system also holds the Observation.code, hemoglobinopathy-screening. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [NMDP Hemoglobinopathy Screening Value Set](ValueSet-nmdp-hemoglobinopathy-screening-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "nmdp-hemoglobinopathy-screening",
  "url" : "http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code",
  "version" : "0.1.0",
  "name" : "NMDPHemoglobinopathyScreeningCS",
  "title" : "NMDP Hemoglobinopathy Screening Code System",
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
  "description" : "Hemoglobinopathy screening results for a Cord Blood Unit, taken from the ESB hemoglobinopathyScreeningCode. No standard terminology exists for this categorical result. The same system also holds the Observation.code, hemoglobinopathy-screening.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 15,
  "concept" : [{
    "code" : "hemoglobinopathy-screening",
    "display" : "Hemoglobinopathy screening",
    "definition" : "The Observation.code for the screening result."
  },
  {
    "code" : "NM",
    "display" : "Normal (Hb F and A present)"
  },
  {
    "code" : "HT",
    "display" : "Hemoglobin Trait (Hb F and A present with S, C, or E or other structural variants where A is quantitatively greater)"
  },
  {
    "code" : "H",
    "display" : "Homozygous C or E, non-disease (Hb F present with C, E, other structural variants in the absence of A)"
  },
  {
    "code" : "ASC",
    "display" : "Alpha Thalassemia, Silent Carrier (One alpha gene deletion, silent carrier)"
  },
  {
    "code" : "ATT",
    "display" : "Alpha Thalassemia Trait (Two alpha gene deletions, alpha thalassemia trait)"
  },
  {
    "code" : "BTT",
    "display" : "Beta Thalassemia plus structural variants (Hb F and A present with C or E or other structural variants that are quantitatively greater than A)"
  },
  {
    "code" : "SBT",
    "display" : "Sickle Beta Thalassemia (Hb F and A present where S is quantitatively greater than A)"
  },
  {
    "code" : "HD",
    "display" : "Hemoglobin Disease (Hb F present with S, SC, SE)"
  },
  {
    "code" : "ASD",
    "display" : "Alpha Thalassemia, severe disease (Three alpha gene deletions, severe disease)"
  },
  {
    "code" : "MT",
    "display" : "Multiple Trait"
  },
  {
    "code" : "D",
    "display" : "Not Done"
  },
  {
    "code" : "U",
    "display" : "Unknown"
  },
  {
    "code" : "CD",
    "display" : "Can be done"
  },
  {
    "code" : "NC",
    "display" : "Cannot be done"
  }]
}

```
