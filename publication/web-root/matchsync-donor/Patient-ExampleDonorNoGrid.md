# Example Donor Without Identifier (rid path) - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Donor Without Identifier (rid path)**

## Example Patient: Example Donor Without Identifier (rid path)

Profile: [NMDP Donor Patient](StructureDefinition-nmdp-donor-patient.md)

Anonymous Patient Female, DoB: 1998-11-02

-------

| | |
| :--- | :--- |
| [Donor Status](StructureDefinition-donor-status.md) | active |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "ExampleDonorNoGrid",
  "meta" : {
    "profile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient"]
  },
  "extension" : [{
    "url" : "http://fhir.nmdp.org/StructureDefinition/donor-status",
    "valueString" : "active"
  }],
  "gender" : "female",
  "birthDate" : "1998-11-02"
}

```
