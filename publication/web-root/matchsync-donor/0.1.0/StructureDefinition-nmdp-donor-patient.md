# NMDP Donor Patient - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Donor Patient**

## Resource Profile: NMDP Donor Patient 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:NMDPDonorPatient |

 
A hematopoietic cell donor registered in the NMDP registry, as returned by the Donor API. 
On the `grid` path the Patient.id is the GRID and the GRID is returned as an identifier. On the `rid` path, associated donors are identified only by their enterprise GUID in Patient.id and carry no identifier. The API does not return a name, address or contact details, so this profile does not require them (see ADR-0007). 

**Usages:**

* Examples for this Profile: [Patient/ExampleDeceasedDonor](Patient-ExampleDeceasedDonor.md), [Patient/ExampleDeferredDonor](Patient-ExampleDeferredDonor.md), [Patient/ExampleDonorNoGrid](Patient-ExampleDonorNoGrid.md) and [Patient/ExampleNMDPDonor](Patient-ExampleNMDPDonor.md)
* CapabilityStatements using this Profile: [NMDP Donor API Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/nmdp.fhir.donor-patient|current/StructureDefinition/StructureDefinition-nmdp-donor-patient.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-nmdp-donor-patient.csv), [Excel](StructureDefinition-nmdp-donor-patient.xlsx), [Schematron](StructureDefinition-nmdp-donor-patient.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "nmdp-donor-patient",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient",
  "version" : "0.1.0",
  "name" : "NMDPDonorPatient",
  "title" : "NMDP Donor Patient",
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
  "description" : "A hematopoietic cell donor registered in the NMDP registry, as returned by the Donor API.\n\nOn the `grid` path the Patient.id is the GRID and the GRID is returned as an identifier. On the `rid`\npath, associated donors are identified only by their enterprise GUID in Patient.id and carry no\nidentifier. The API does not return a name, address or contact details, so this profile does not\nrequire them (see ADR-0007).",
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
  },
  {
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "loinc",
    "uri" : "http://loinc.org",
    "name" : "LOINC code for the element"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Patient",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Patient",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Patient",
      "path" : "Patient"
    },
    {
      "id" : "Patient.extension",
      "path" : "Patient.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Patient.extension:race",
      "path" : "Patient.extension",
      "sliceName" : "race",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org/fhir/us/core/StructureDefinition/us-core-race"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Patient.extension:ethnicity",
      "path" : "Patient.extension",
      "sliceName" : "ethnicity",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org/fhir/us/core/StructureDefinition/us-core-ethnicity"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Patient.extension:donorStatus",
      "path" : "Patient.extension",
      "sliceName" : "donorStatus",
      "short" : "Donor registry status",
      "definition" : "The donor's registry status as a lowercase string (available, active, temporarily unavailable, deleted, not available). Omitted when the status is unmapped.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://fhir.nmdp.org/StructureDefinition/donor-status"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier",
      "path" : "Patient.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slice on identifier system",
        "rules" : "open"
      },
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:grid",
      "path" : "Patient.identifier",
      "sliceName" : "grid",
      "short" : "Donor GRID",
      "definition" : "The NMDP GRID. System: http://nmdp.org/identifier/grid. Present on the grid path.",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:grid.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "patternUri" : "http://nmdp.org/identifier/grid"
    },
    {
      "id" : "Patient.identifier:grid.value",
      "path" : "Patient.identifier.value",
      "min" : 1
    },
    {
      "id" : "Patient.identifier:sourceId",
      "path" : "Patient.identifier",
      "sliceName" : "sourceId",
      "short" : "Donor source ID",
      "definition" : "The donor's source ID. Returned only when the ESB identifier has qualifier 1 and a business-partner GUID other than the sentinel value. System: http://nmdp.org/identifier/source-id",
      "min" : 0,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:sourceId.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "patternUri" : "http://nmdp.org/identifier/source-id"
    },
    {
      "id" : "Patient.identifier:sourceId.value",
      "path" : "Patient.identifier.value",
      "min" : 1
    },
    {
      "id" : "Patient.gender",
      "path" : "Patient.gender",
      "mustSupport" : true
    },
    {
      "id" : "Patient.birthDate",
      "path" : "Patient.birthDate",
      "mustSupport" : true
    }]
  }
}

```
