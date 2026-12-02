# CBU Status - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **CBU Status**

## Extension: CBU Status 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/StructureDefinition/cbu-status | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:CBUStatus |

The registry status of a Cord Blood Unit (CBU) in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string (e.g., 'available').

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [NMDP Cord Blood Unit (CBU) Patient](StructureDefinition-nmdp-cbu-patient.md)
* Examples for this Extension: [Patient/ExampleCBUPatient](Patient-ExampleCBUPatient.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/nmdp.fhir.donor-patient|current/StructureDefinition/StructureDefinition-cbu-status.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-cbu-status.csv), [Excel](StructureDefinition-cbu-status.xlsx), [Schematron](StructureDefinition-cbu-status.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "cbu-status",
  "url" : "http://fhir.nmdp.org/StructureDefinition/cbu-status",
  "version" : "0.1.0",
  "name" : "CBUStatus",
  "title" : "CBU Status",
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
  "description" : "The registry status of a Cord Blood Unit (CBU) in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string (e.g., 'available').",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Patient"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "CBU Status",
      "definition" : "The registry status of a Cord Blood Unit (CBU) in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string (e.g., 'available')."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://fhir.nmdp.org/StructureDefinition/cbu-status"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "short" : "CBU registry status",
      "definition" : "The current registry status of the cord blood unit as a lowercase string. The same values as the donor status code system apply.",
      "min" : 1,
      "type" : [{
        "code" : "string"
      }]
    }]
  }
}

```
