# Example Recipient Patient - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Recipient Patient**

## Example Patient: Example Recipient Patient

Profile: [NMDP Recipient Patient](StructureDefinition-nmdp-recipient-patient.md)

Anonymous Patient Female, DoB: 1975-06-20 ( http://nmdp.org/identifier/rid#7216153)

-------

| | |
| :--- | :--- |
| Other Id: | `http://nmdp.org/identifier/local-id`/3228174 |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "ExampleRecipientPatient",
  "meta" : {
    "profile" : ["http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-recipient-patient"]
  },
  "identifier" : [{
    "system" : "http://nmdp.org/identifier/rid",
    "value" : "7216153"
  },
  {
    "system" : "http://nmdp.org/identifier/local-id",
    "value" : "3228174"
  }],
  "gender" : "female",
  "birthDate" : "1975-06-20"
}

```
