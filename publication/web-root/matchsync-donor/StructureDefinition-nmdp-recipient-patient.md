# NMDP Recipient Patient - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NMDP Recipient Patient**

## Resource Profile: NMDP Recipient Patient 

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-recipient-patient | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:NMDPRecipientPatient |

 
The transplant recipient, returned only on the `rid` path of the Donor API. The scope is deliberately small: id (the recipient enterprise GUID), identifiers, birthDate and gender. The API returns no recipient name, race, ethnicity, weight or HLA. 

**Usages:**

* Examples for this Profile: [Patient/ExampleRecipientPatient](Patient-ExampleRecipientPatient.md)
* CapabilityStatements using this Profile: [NMDP Donor API Capability Statement](CapabilityStatement-NMDPDonorAPICapabilityStatement.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/nmdp.fhir.donor-patient|current/StructureDefinition/StructureDefinition-nmdp-recipient-patient.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-nmdp-recipient-patient.csv), [Excel](StructureDefinition-nmdp-recipient-patient.xlsx), [Schematron](StructureDefinition-nmdp-recipient-patient.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "nmdp-recipient-patient",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-recipient-patient",
  "version" : "0.1.0",
  "name" : "NMDPRecipientPatient",
  "title" : "NMDP Recipient Patient",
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
  "description" : "The transplant recipient, returned only on the `rid` path of the Donor API. The scope is\ndeliberately small: id (the recipient enterprise GUID), identifiers, birthDate and gender. The API\nreturns no recipient name, race, ethnicity, weight or HLA.",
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
      "id" : "Patient.identifier:rid",
      "path" : "Patient.identifier",
      "sliceName" : "rid",
      "short" : "Recipient ID (RID)",
      "definition" : "The recipient ID. Derived from the ESB identifier with qualifier 1 and the sentinel business-partner GUID. System: http://nmdp.org/identifier/rid",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:rid.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "patternUri" : "http://nmdp.org/identifier/rid"
    },
    {
      "id" : "Patient.identifier:rid.value",
      "path" : "Patient.identifier.value",
      "min" : 1
    },
    {
      "id" : "Patient.identifier:localId",
      "path" : "Patient.identifier",
      "sliceName" : "localId",
      "short" : "Transplant center local ID",
      "definition" : "The recipient's local ID at the transplant center. Derived from the ESB identifier with qualifier 1 and a non-sentinel business-partner GUID. System: http://nmdp.org/identifier/local-id",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:localId.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "patternUri" : "http://nmdp.org/identifier/local-id"
    },
    {
      "id" : "Patient.identifier:localId.value",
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
