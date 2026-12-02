# Examples - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Examples**

## Examples

# Examples

This page lists the example instances in the NMDP Donor Patient IG. The Donor API returns these resources inside a `collection` Bundle, so each example is one entry of such a response. The examples mirror what the API returns: no names, and lowercase registry status values.

For a representative **response** Bundle, see [Example Donor API Response](#example-donor-api-response) at the bottom of this page.

## Example Instances

| | | |
| :--- | :--- | :--- |
| [ExampleNMDPDonor](Patient-ExampleNMDPDonor.md) | [NMDPDonorPatient](StructureDefinition-nmdp-donor-patient.md) | A donor returned on the grid path |
| [ExampleDeferredDonor](Patient-ExampleDeferredDonor.md) | [NMDPDonorPatient](StructureDefinition-nmdp-donor-patient.md) | A temporarily unavailable donor with both GRID and source-id |
| [ExampleDonorNoGrid](Patient-ExampleDonorNoGrid.md) | [NMDPDonorPatient](StructureDefinition-nmdp-donor-patient.md) | An associated donor on the rid path, with no identifier |
| [ExampleDeceasedDonor](Patient-ExampleDeceasedDonor.md) | [NMDPDonorPatient](StructureDefinition-nmdp-donor-patient.md) | A donor whose registry status is deleted |
| [ExampleCBUPatient](Patient-ExampleCBUPatient.md) | [NMDPCBUPatient](StructureDefinition-nmdp-cbu-patient.md) | A CBU returned on the cbuid path |
| [ExampleRecipientPatient](Patient-ExampleRecipientPatient.md) | [NMDPRecipientPatient](StructureDefinition-nmdp-recipient-patient.md) | The recipient returned on the rid path |
| [ExampleDonorOrder](ServiceRequest-ExampleDonorOrder.md) | [NMDPDonorOrder](StructureDefinition-nmdp-donor-order.md) | A confirmatory typing order with a logical recipient reference |
| [ExampleCBUOrder](ServiceRequest-ExampleCBUOrder.md) | [NMDPCBUOrder](StructureDefinition-nmdp-cbu-order.md) | A CBU order with literal references |
| [ExampleDonorABORh](Observation-ExampleDonorABORh.md) | [NMDPABORhObservation](StructureDefinition-nmdp-abo-rh-observation.md) | Donor ABO/Rh (O Pos) |
| [ExampleDonorCMV](Observation-ExampleDonorCMV.md) | [NMDPCMVObservation](StructureDefinition-nmdp-cmv-observation.md) | Donor CMV (Negative) |
| [ExampleDonorBodyWeight](Observation-ExampleDonorBodyWeight.md) | [NMDPBodyWeightObservation](StructureDefinition-nmdp-body-weight-observation.md) | Donor weight (82 kg) |
| [ExampleCBUHemoglobinopathy](Observation-ExampleCBUHemoglobinopathy.md) | [NMDPHemoglobinopathyObservation](StructureDefinition-nmdp-hemoglobinopathy-observation.md) | CBU screening result NM (normal) |
| [ExampleHLAGenotypeA](Observation-ExampleHLAGenotypeA.md) | [NMDPHLAGenotype](StructureDefinition-nmdp-hla-genotype.md) | HLA-A genotype |
| [ExampleHLAGenotypeB](Observation-ExampleHLAGenotypeB.md) | [NMDPHLAGenotype](StructureDefinition-nmdp-hla-genotype.md) | HLA-B genotype |
| [ExampleHLAGenotypeC](Observation-ExampleHLAGenotypeC.md) | [NMDPHLAGenotype](StructureDefinition-nmdp-hla-genotype.md) | HLA-C genotype |
| [ExampleHLAGenotypeDRB1](Observation-ExampleHLAGenotypeDRB1.md) | [NMDPHLAGenotype](StructureDefinition-nmdp-hla-genotype.md) | HLA-DRB1 genotype |

### Patient examples

* **ExampleNMDPDonor** carries the GRID (`6939DKM001392612726`), gender, birth date, US Core race and ethnicity, and `donor-status` `available`.
* **ExampleDeferredDonor** has `donor-status` `temporarily unavailable` and a `source-id` identifier next to the GRID.
* **ExampleDonorNoGrid** shows an associated donor on the `rid` path. The API identifies it only by its enterprise GUID in `Patient.id` and returns no identifier.
* **ExampleDeceasedDonor** has `donor-status` `deleted`.
* **ExampleCBUPatient** carries the `cbu-source-id` and `cbu-status` `available`.
* **ExampleRecipientPatient** carries the `rid` and `local-id` identifiers, gender and birth date.

### Order examples

* **ExampleDonorOrder** is a grid-path order. The recipient is not in the Bundle, so `subject` is a logical reference (`type` Patient plus an identifier under `http://nmdp.org/identifier/recipient-guid`) and `performer` is the donor. The order type is `CT`. `authoredOn` and `occurrenceDateTime` are dates without a time.
* **ExampleCBUOrder** is a rid-path order. `subject` is the recipient Patient and `performer` is the CBU Patient. The code is an ESB service code returned as-is (`FSRCH`, with the display equal to the code).

### HLA Genotype examples

Each observation is a single-locus genotype. The `Observation.code` is the locus LOINC code (for example `57290-9` for HLA-A). The value is a GL String under `http://glstring.org` with no `hla#<version>#` prefix. Each allele carries the locus prefix and alleles are joined with `+`.

## Using Examples for Validation

### Validate with the FHIR Validator

You can validate resources against this IG's profiles using the [HL7 FHIR Validator](https://confluence.hl7.org/display/FHIR/Using+the+FHIR+Validator):

```
java -jar validator_cli.jar patient-resource.json \
  -ig nmdp.fhir.donor-patient#0.1.0 \
  -profile http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient

```

### Validate with SUSHI

During development, running SUSHI validates that example instances conform to their declared profiles:

```
pnpm sushi

```

### Write Your Own Examples

To add a new example, create a `.fsh` file in `input/fsh/examples/`:

```
Instance: ExampleNewDonor
InstanceOf: NMDPDonorPatient
Usage: #example
Title: "Example New Donor"
Description: "Description of what this example demonstrates."
* identifier[grid].system = $nmdp-id-grid
* identifier[grid].value = "6939DKM001392612726"
* gender = #female
* birthDate = "1990-01-01"

```

Key requirements:

* `InstanceOf` must reference a profile defined in this IG
* `Usage: #example` marks it as an example
* Use aliases from `aliases.fsh` for system URIs 

## Example Donor API Response

 

This section shows a representative **response** returned by the NMDP Donor API for a request. It is provided purely to illustrate the shape of the data a client receives.

> **This is API output, not input.** Clients do **not** send this Bundle to the API. It is an example of what the Donor API returns. A client issues a search (for example, a `GET` with the `rid` query parameter) and the server responds with a `Bundle` of type `collection` like the one below. Do not treat any part of this example as a required request payload.

### What the response contains

The response is a FHIR `Bundle` (`type: collection`). In this condensed example it carries **two donor Patients**, each accompanied by the Observations that describe that donor:

* **Donor `1ABCD2345EF6GH7`** — an adult male donor, with ABO/Rh, CMV, body weight, and HLA-A/B/DRB1 typing results.
* **Donor `9ZYXW8765VU4TS3`** — an adult female donor, with ABO/Rh, CMV, body weight, and HLA-A/B/DRB1 typing results.

Each `Observation` references its donor through the entry `fullUrl` using `subject.reference`. A `grid` response carries one donor. A `rid` response also carries the recipient Patient, any associated CBUs, and the authorized order (`ServiceRequest`) resources. This condensed example puts two donors in one Bundle, which a real response does not do. On the `rid` path, associated donors are identified only by their enterprise GUID and carry no identifier. Orders are omitted here to keep the example focused on the donor data.

### Example response Bundle

```
{
  "resourceType": "Bundle",
  "type": "collection",
  "entry": [
    {
      "fullUrl": "urn:uuid:22222222-2222-2222-2222-222222222222",
      "resource": {
        "resourceType": "Patient",
        "id": "1ABCD2345EF6GH7",
        "identifier": [
          {
            "system": "http://nmdp.org/identifier/grid",
            "value": "1ABCD2345EF6GH7"
          },
          {
            "system": "http://nmdp.org/identifier/source-id",
            "value": "DON-SRC-4401"
          }
        ],
        "birthDate": "1994-06-12",
        "gender": "male",
        "extension": [
          {
            "url": "http://hl7.org/fhir/us/core/StructureDefinition/us-core-race",
            "extension": [
              {
                "url": "ombCategory",
                "valueCoding": {
                  "system": "urn:oid:2.16.840.1.113883.6.238",
                  "code": "2106-3",
                  "display": "White"
                }
              },
              {
                "url": "text",
                "valueString": "White"
              }
            ]
          },
          {
            "url": "http://hl7.org/fhir/us/core/StructureDefinition/us-core-ethnicity",
            "extension": [
              {
                "url": "ombCategory",
                "valueCoding": {
                  "system": "urn:oid:2.16.840.1.113883.6.238",
                  "code": "2186-5",
                  "display": "Not Hispanic or Latino"
                }
              },
              {
                "url": "text",
                "valueString": "Not Hispanic or Latino"
              }
            ]
          },
          {
            "url": "http://fhir.nmdp.org/StructureDefinition/donor-status",
            "valueString": "available"
          }
        ]
      }
    },
    {
      "fullUrl": "urn:uuid:22222222-2222-2222-2222-222222222222a1",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "882-1",
              "display": "ABO and Rh group [Type] in Blood"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:22222222-2222-2222-2222-222222222222"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "LA21325-8",
              "display": "A Pos"
            }
          ]
        }
      }
    },
    {
      "fullUrl": "urn:uuid:22222222-2222-2222-2222-222222222222a2",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "22244-8",
              "display": "CMV IgG Ab [Presence] in Serum"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:22222222-2222-2222-2222-222222222222"
        },
        "valueCodeableConcept": {
          "text": "Negative"
        }
      }
    },
    {
      "fullUrl": "urn:uuid:22222222-2222-2222-2222-222222222222a3",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "29463-7",
              "display": "Body weight"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:22222222-2222-2222-2222-222222222222"
        },
        "valueQuantity": {
          "value": 82,
          "unit": "kg",
          "system": "http://unitsofmeasure.org",
          "code": "kg"
        }
      }
    },
    {
      "fullUrl": "urn:uuid:22222222-2222-2222-2222-222222222222b1",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "57290-9",
              "display": "HLA-A [Type] by High resolution"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:22222222-2222-2222-2222-222222222222"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://glstring.org",
              "code": "HLA-A*01:01+HLA-A*02:01"
            }
          ]
        }
      }
    },
    {
      "fullUrl": "urn:uuid:22222222-2222-2222-2222-222222222222b2",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "57291-7",
              "display": "HLA-B [Type] by High resolution"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:22222222-2222-2222-2222-222222222222"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://glstring.org",
              "code": "HLA-B*07:02+HLA-B*08:01"
            }
          ]
        }
      }
    },
    {
      "fullUrl": "urn:uuid:22222222-2222-2222-2222-222222222222b3",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "57293-3",
              "display": "HLA-DRB1 [Type] by High resolution"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:22222222-2222-2222-2222-222222222222"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://glstring.org",
              "code": "HLA-DRB1*15:01+HLA-DRB1*03:01"
            }
          ]
        }
      }
    },
    {
      "fullUrl": "urn:uuid:44444444-4444-4444-4444-444444444444",
      "resource": {
        "resourceType": "Patient",
        "id": "9ZYXW8765VU4TS3",
        "identifier": [
          {
            "system": "http://nmdp.org/identifier/grid",
            "value": "9ZYXW8765VU4TS3"
          },
          {
            "system": "http://nmdp.org/identifier/source-id",
            "value": "DON-SRC-4402"
          }
        ],
        "birthDate": "1988-11-30",
        "gender": "female",
        "extension": [
          {
            "url": "http://hl7.org/fhir/us/core/StructureDefinition/us-core-race",
            "extension": [
              {
                "url": "ombCategory",
                "valueCoding": {
                  "system": "urn:oid:2.16.840.1.113883.6.238",
                  "code": "2054-5",
                  "display": "Black or African American"
                }
              },
              {
                "url": "text",
                "valueString": "Black or African American"
              }
            ]
          },
          {
            "url": "http://hl7.org/fhir/us/core/StructureDefinition/us-core-ethnicity",
            "extension": [
              {
                "url": "ombCategory",
                "valueCoding": {
                  "system": "urn:oid:2.16.840.1.113883.6.238",
                  "code": "2135-2",
                  "display": "Hispanic or Latino"
                }
              },
              {
                "url": "text",
                "valueString": "Hispanic or Latino"
              }
            ]
          },
          {
            "url": "http://fhir.nmdp.org/StructureDefinition/donor-status",
            "valueString": "available"
          }
        ]
      }
    },
    {
      "fullUrl": "urn:uuid:44444444-4444-4444-4444-444444444444a1",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "882-1",
              "display": "ABO and Rh group [Type] in Blood"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:44444444-4444-4444-4444-444444444444"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "LA21321-7",
              "display": "O Pos"
            }
          ]
        }
      }
    },
    {
      "fullUrl": "urn:uuid:44444444-4444-4444-4444-444444444444a2",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "22244-8",
              "display": "CMV IgG Ab [Presence] in Serum"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:44444444-4444-4444-4444-444444444444"
        },
        "valueCodeableConcept": {
          "text": "Positive"
        }
      }
    },
    {
      "fullUrl": "urn:uuid:44444444-4444-4444-4444-444444444444a3",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "29463-7",
              "display": "Body weight"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:44444444-4444-4444-4444-444444444444"
        },
        "valueQuantity": {
          "value": 65,
          "unit": "kg",
          "system": "http://unitsofmeasure.org",
          "code": "kg"
        }
      }
    },
    {
      "fullUrl": "urn:uuid:44444444-4444-4444-4444-444444444444b1",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "57290-9",
              "display": "HLA-A [Type] by High resolution"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:44444444-4444-4444-4444-444444444444"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://glstring.org",
              "code": "HLA-A*03:01+HLA-A*24:02"
            }
          ]
        }
      }
    },
    {
      "fullUrl": "urn:uuid:44444444-4444-4444-4444-444444444444b2",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "57291-7",
              "display": "HLA-B [Type] by High resolution"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:44444444-4444-4444-4444-444444444444"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://glstring.org",
              "code": "HLA-B*15:01+HLA-B*44:02"
            }
          ]
        }
      }
    },
    {
      "fullUrl": "urn:uuid:44444444-4444-4444-4444-444444444444b3",
      "resource": {
        "resourceType": "Observation",
        "status": "final",
        "code": {
          "coding": [
            {
              "system": "http://loinc.org",
              "code": "57293-3",
              "display": "HLA-DRB1 [Type] by High resolution"
            }
          ]
        },
        "subject": {
          "reference": "urn:uuid:44444444-4444-4444-4444-444444444444"
        },
        "valueCodeableConcept": {
          "coding": [
            {
              "system": "http://glstring.org",
              "code": "HLA-DRB1*04:01+HLA-DRB1*07:01"
            }
          ]
        }
      }
    }
  ]
}

```

