# Example Deleted Donor - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Deleted Donor**

## Example Patient: Example Deleted Donor

Profile: [NMDP Donor Patient](StructureDefinition-nmdp-donor-patient.md)

Anonymous Patient Male, DoB: 1970-04-10 ( http://nmdp.org/identifier/grid#3553DKM004182337541)

-------

| | |
| :--- | :--- |
| [Donor Status](StructureDefinition-donor-status.md) | deleted |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "ExampleDeceasedDonor",
  "meta" : {
    "profile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient"]
  },
  "extension" : [{
    "url" : "http://fhir.nmdp.org/StructureDefinition/donor-status",
    "valueString" : "deleted"
  }],
  "identifier" : [{
    "system" : "http://nmdp.org/identifier/grid",
    "value" : "3553DKM004182337541"
  }],
  "gender" : "male",
  "birthDate" : "1970-04-10"
}

```
