# Home - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Home**

## Home

| | |
| :--- | :--- |
| *Official URL*:http://fhir.nmdp.org/ig/donor-patient/ImplementationGuide/nmdp.fhir.donor-patient | *Version*:0.1.0 |
| Draft as of 2026-12-02 | *Computable Name*:NMDPDonorPatient |

# NMDP Donor Patient Implementation Guide

This Implementation Guide defines the FHIR data contract of the NMDP (National Marrow Donor Program / Be The Match) Donor API. The API returns donor, cord blood unit (CBU) and recipient data, together with the orders a transplant center is authorized to see. The Donor API is the source of truth for this IG: the profiles describe what the API returns.

## How the API works

The API is a single `GET` endpoint. The caller sends exactly one of these query parameters:

| | |
| :--- | :--- |
| `grid` | The donor with that GRID, its Observations, and its authorized orders |
| `cbuid` | The CBU with that source ID, its Observations, and its authorized orders |
| `rid` | The recipient, plus each associated donor and CBU that has an authorized order, with their Observations and orders |

`rid` takes precedence over `grid` and `cbuid`. Sending `grid` and `cbuid` together is rejected with a 400.

The response is a FHIR `Bundle` of type `collection` whose entries are linked by `urn:uuid` `fullUrl` values. Donor and CBU data are returned only if the caller's transplant center has at least one authorized order for the subject. Otherwise the API returns a 200 with an empty Bundle, which is identical to the response for an unknown subject. Errors are returned as an `OperationOutcome`. See [Capability Statement](capability-statement.md) and [Security and Privacy](security-and-privacy.md).

## Scope

* **Donor** — date of birth, gender, race, ethnicity, ABO/Rh, CMV, weight, HLA, registry status
* **CBU** — date of birth, gender, race, ethnicity, ABO/Rh, CMV, weight, HLA, hemoglobinopathy screening, registry status
* **Recipient** — enterprise ID, RID, local ID, date of birth, gender
* **Orders** — donor confirmatory typing orders and CBU orders, as `ServiceRequest`

The API does not return names, addresses, contact details, organizations or specimens.

## Profiles

| | | |
| :--- | :--- | :--- |
| [NMDPDonorPatient](StructureDefinition-nmdp-donor-patient.md) | Patient | A donor |
| [NMDPCBUPatient](StructureDefinition-nmdp-cbu-patient.md) | Patient | A cord blood unit |
| [NMDPRecipientPatient](StructureDefinition-nmdp-recipient-patient.md) | Patient | The recipient (rid path only) |
| [NMDPABORhObservation](StructureDefinition-nmdp-abo-rh-observation.md) | Observation | ABO and Rh group |
| [NMDPCMVObservation](StructureDefinition-nmdp-cmv-observation.md) | Observation | CMV IgG antibody |
| [NMDPBodyWeightObservation](StructureDefinition-nmdp-body-weight-observation.md) | Observation | Body weight in kg |
| [NMDPHLAGenotype](StructureDefinition-nmdp-hla-genotype.md) | Observation | HLA genotype for one locus |
| [NMDPHemoglobinopathyObservation](StructureDefinition-nmdp-hemoglobinopathy-observation.md) | Observation | CBU hemoglobinopathy screening |
| [NMDPDonorOrder](StructureDefinition-nmdp-donor-order.md) | ServiceRequest | A donor order (confirmatory typing) |
| [NMDPCBUOrder](StructureDefinition-nmdp-cbu-order.md) | ServiceRequest | A CBU order |

## Extensions

| | | |
| :--- | :--- | :--- |
| [DonorStatus](StructureDefinition-donor-status.md) | Patient | The registry status of a donor |
| [CBUStatus](StructureDefinition-cbu-status.md) | Patient | The registry status of a CBU |

## Dependencies

This IG depends on:

* [FHIR R4 (4.0.1)](http://hl7.org/fhir/R4/)
* [US Core 6.1.0](http://hl7.org/fhir/us/core/STU6.1/), for the Race and Ethnicity extensions only



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "nmdp.fhir.donor-patient",
  "url" : "http://fhir.nmdp.org/ig/donor-patient/ImplementationGuide/nmdp.fhir.donor-patient",
  "version" : "0.1.0",
  "name" : "NMDPDonorPatient",
  "title" : "NMDP Donor Patient Implementation Guide",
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
  "description" : "FHIR Implementation Guide for NMDP donor demographics, identifiers, and registration data used by the FHIR Donor API.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "US",
      "display" : "United States of America"
    }]
  }],
  "packageId" : "nmdp.fhir.donor-patient",
  "license" : "Apache-2.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "hl7tx",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on HL7 Terminology"
    }],
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "7.5.0"
  },
  {
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.4.1"
  },
  {
    "id" : "hl7_fhir_us_core",
    "uri" : "http://hl7.org/fhir/us/core/ImplementationGuide/hl7.fhir.us.core",
    "packageId" : "hl7.fhir.us.core",
    "version" : "6.1.0"
  }],
  "definition" : {
    "extension" : [{
      "extension" : [{
        "url" : "code",
        "valueString" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2024+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "ci-build"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "excludettl"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/cmv-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/donor-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/order-type"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://terminology.nmdp.org/codesystem/hla-gene-name"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/StructureDefinition/donor-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/StructureDefinition/cbu-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/ig/donor-patient/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueString" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.1.2"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2024+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "ci-build"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludettl"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/cmv-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/donor-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/CodeSystem/order-type"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://terminology.nmdp.org/codesystem/hla-gene-name"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/StructureDefinition/donor-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/StructureDefinition/cbu-status"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.nmdp.org/ig/donor-patient/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-abo-rh-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-abo-rh-type-vs"
      },
      "name" : "ABO/Rh Blood Type Value Set",
      "description" : "LOINC Answer List LL2972-9 codes for ABO and Rh blood group types.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-cbu-status.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/cbu-status"
      },
      "name" : "CBU Status",
      "description" : "The registry status of a Cord Blood Unit (CBU) in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string (e.g., 'available').",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-donor-status.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/donor-status"
      },
      "name" : "Donor Status",
      "description" : "The registry status of a donor in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string: 'available', 'active', 'temporarily unavailable', 'deleted' or 'not available'.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleCBUHemoglobinopathy.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleCBUHemoglobinopathy"
      },
      "name" : "Example CBU Hemoglobinopathy Screening Observation",
      "description" : "A normal hemoglobinopathy screening result (code NM) for a Cord Blood Unit.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hemoglobinopathy-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-ExampleCBUOrder.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/ExampleCBUOrder"
      },
      "name" : "Example CBU Order (rid path)",
      "description" : "An example CBU order returned on the rid path. Both the subject (recipient) and the performer (CBU) are literal references to Patients in the Bundle. The code is an ESB serviceCode returned as-is, with the code and display equal.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-order"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-ExampleCBUPatient.html"
      }],
      "reference" : {
        "reference" : "Patient/ExampleCBUPatient"
      },
      "name" : "Example CBU Patient",
      "description" : "An example Cord Blood Unit (CBU) returned on the cbuid path. The API returns the CBU source ID as Patient.id and as the cbu-source-id identifier, with no name.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cbu-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-ExampleDeceasedDonor.html"
      }],
      "reference" : {
        "reference" : "Patient/ExampleDeceasedDonor"
      },
      "name" : "Example Deleted Donor",
      "description" : "A donor whose registry status is deleted (ESB code DE), demonstrating the donor-status extension.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleDonorABORh.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleDonorABORh"
      },
      "name" : "Example Donor ABO/Rh Observation",
      "description" : "An example ABO/Rh blood group observation for a donor (O Positive).",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-abo-rh-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleDonorBodyWeight.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleDonorBodyWeight"
      },
      "name" : "Example Donor Body Weight Observation",
      "description" : "An example body weight observation for a donor (82 kg).",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-body-weight-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleDonorCMV.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleDonorCMV"
      },
      "name" : "Example Donor CMV Observation",
      "description" : "An example CMV IgG antibody observation for a donor (Negative).",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-cmv-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-ExampleDonorOrder.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/ExampleDonorOrder"
      },
      "name" : "Example Donor CT Order (grid path)",
      "description" : "An example confirmatory typing order returned on the grid path. The recipient is not in the Bundle, so the subject is a logical reference by recipient GUID. The performer is the donor.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-order"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-ExampleDonorNoGrid.html"
      }],
      "reference" : {
        "reference" : "Patient/ExampleDonorNoGrid"
      },
      "name" : "Example Donor Without Identifier (rid path)",
      "description" : "An associated donor returned on the rid path. The API identifies it only by its enterprise GUID in Patient.id and returns no identifier.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleHLAGenotypeA.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleHLAGenotypeA"
      },
      "name" : "Example HLA-A Genotype",
      "description" : "An example HLA-A genotype observation showing a donor typed as HLA-A*02:01+HLA-A*03:01.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hla-genotype"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleHLAGenotypeB.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleHLAGenotypeB"
      },
      "name" : "Example HLA-B Genotype",
      "description" : "An example HLA-B genotype observation showing a donor typed as HLA-B*07:02+HLA-B*44:02.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hla-genotype"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleHLAGenotypeC.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleHLAGenotypeC"
      },
      "name" : "Example HLA-C Genotype",
      "description" : "An example HLA-C genotype observation showing a donor typed as HLA-C*07:01+HLA-C*05:01.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hla-genotype"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ExampleHLAGenotypeDRB1.html"
      }],
      "reference" : {
        "reference" : "Observation/ExampleHLAGenotypeDRB1"
      },
      "name" : "Example HLA-DRB1 Genotype",
      "description" : "An example HLA-DRB1 genotype observation showing a donor typed as HLA-DRB1*15:01+HLA-DRB1*03:01.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-hla-genotype"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-ExampleMatchSyncDonorPatient.html"
      }],
      "reference" : {
        "reference" : "Patient/ExampleMatchSyncDonorPatient"
      },
      "name" : "Example MatchSync Donor Patient",
      "description" : "A synthetic example patient used to demonstrate the starter profile.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/matchsync-donor-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-ExampleNMDPDonor.html"
      }],
      "reference" : {
        "reference" : "Patient/ExampleNMDPDonor"
      },
      "name" : "Example NMDP Donor",
      "description" : "An example donor returned on the grid path. The API returns the GRID as Patient.id and as an identifier, with no name.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-ExampleRecipientPatient.html"
      }],
      "reference" : {
        "reference" : "Patient/ExampleRecipientPatient"
      },
      "name" : "Example Recipient Patient",
      "description" : "An example recipient returned on the rid path. The API returns the recipient enterprise GUID as Patient.id, the RID and local ID as identifiers, birthDate and gender. It returns no name.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-recipient-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-ExampleDeferredDonor.html"
      }],
      "reference" : {
        "reference" : "Patient/ExampleDeferredDonor"
      },
      "name" : "Example Temporarily Unavailable Donor",
      "description" : "A donor who is temporarily unavailable (ESB code TU), with a source ID identifier alongside the GRID.",
      "exampleCanonical" : "http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/nmdp-donor-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-glstring-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-glstring-vs"
      },
      "name" : "GL String Code Value Set",
      "description" : "GL Strings from glstring.org as returned by the Donor API. Codes represent HLA genotypes in GL String format without a version prefix (e.g., HLA-A*02:RNFK or HLA-DRB1*03:UXPE+HLA-DRB1*04:UZPN).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-matchsync-donor-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/matchsync-donor-patient"
      },
      "name" : "MatchSync Donor Patient",
      "description" : "A minimal Patient profile used as the starting point for MatchSync donor data.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-abo-rh-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-abo-rh-observation"
      },
      "name" : "NMDP ABO/Rh Observation",
      "description" : "An observation representing a donor or CBU's ABO and Rh blood group type. Uses LOINC 882-1 and valueCodeableConcept with codes from LOINC Answer List LL2972-9.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-body-weight-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-body-weight-observation"
      },
      "name" : "NMDP Body Weight Observation",
      "description" : "An observation representing a donor's body weight. Uses LOINC 29463-7 and valueQuantity in kg.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-cbu-order.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-cbu-order"
      },
      "name" : "NMDP CBU Order",
      "description" : "A Cord Blood Unit (CBU) order, returned as a ServiceRequest. The API emits one ServiceRequest per\norder. ServiceRequest.code is the first non-blank serviceCode on the customer order line items (then the\nfulfillment order line items), returned as-is, so it is not limited to the codes in the NMDP Order Type code system.\n\nServiceRequest.performer references the CBU Patient. The subject follows the same rules as the donor order: a\nlogical recipient-guid reference on the `cbuid` path, or a literal Patient reference on the `rid` path.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-cmv-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-cmv-observation"
      },
      "name" : "NMDP CMV Observation",
      "description" : "An observation representing a donor or CBU's CMV IgG antibody presence status. Uses LOINC 22244-8 and valueCodeableConcept with text-only values (Positive, Negative).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-nmdp-cmv-status.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/nmdp-cmv-status"
      },
      "name" : "NMDP CMV Status Code System",
      "description" : "Text-based CMV IgG antibody presence values emitted by the Donor API for donors and CBUs. ESB cmvStatus N maps to Negative and P maps to Positive. Other ESB values are omitted.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-cmv-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-cmv-status-vs"
      },
      "name" : "NMDP CMV Status Value Set",
      "description" : "Allowable text-based values for CMV IgG antibody presence status used in NMDP donor and CBU payloads.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-cbu-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-cbu-patient"
      },
      "name" : "NMDP Cord Blood Unit (CBU) Patient",
      "description" : "A Cord Blood Unit (CBU) in the NMDP registry, as returned by the Donor API. A CBU is not a\nreal person. On the `cbuid` path the Patient.id is the CBU source ID and the same value is returned as\nthe cbu-source-id identifier. On the `rid` path, associated CBUs are identified only by their\nenterprise GUID in Patient.id and carry no cbu-source-id. The API does not return a name, so this\nprofile does not require one (see ADR-0007).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NMDPDonorAPICapabilityStatement.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NMDPDonorAPICapabilityStatement"
      },
      "name" : "NMDP Donor API Capability Statement",
      "description" : "Describes the capabilities of the NMDP Donor API. The API is a single GET endpoint selected by the rid, grid or cbuid query parameter. It returns a collection Bundle of Patient, Observation and ServiceRequest resources, or an OperationOutcome on error.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-donor-order.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-donor-order"
      },
      "name" : "NMDP Donor Order",
      "description" : "A donor order, returned as a ServiceRequest. The API emits a donor ServiceRequest only for an order\nwhose customer order has a line item with serviceCode CT (Confirmatory Typing).\n\nServiceRequest.performer references the donor Patient. On the `grid` path the recipient is not in the Bundle, so\nServiceRequest.subject is a logical reference: type Patient with an identifier under the recipient-guid system. If\nthe order has no recipientGuid, the subject is the donor Patient and performer is omitted. On the `rid` path both\nsubject and performer are literal references to Patients in the Bundle.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-donor-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-donor-patient"
      },
      "name" : "NMDP Donor Patient",
      "description" : "A hematopoietic cell donor registered in the NMDP registry, as returned by the Donor API.\n\nOn the `grid` path the Patient.id is the GRID and the GRID is returned as an identifier. On the `rid`\npath, associated donors are identified only by their enterprise GUID in Patient.id and carry no\nidentifier. The API does not return a name, address or contact details, so this profile does not\nrequire them (see ADR-0007).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-nmdp-donor-status.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/nmdp-donor-status"
      },
      "name" : "NMDP Donor Status",
      "description" : "Registry status values emitted by the Donor API for donors and CBUs. The API maps the\nESB nmdpRegistryStatusCode to these lowercase strings (AV, AC, TU, DE, NA). In API payloads the\nvalue is conveyed as a valueString on the donor-status (or cbu-status) extension.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-donor-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-donor-status-vs"
      },
      "name" : "NMDP Donor Status ValueSet",
      "description" : "All registry status values emitted by the Donor API (ESB codes AV, AC, TU, DE, NA).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-nmdp-hemoglobinopathy-screening.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/nmdp-hemoglobinopathy-screening"
      },
      "name" : "NMDP Hemoglobinopathy Screening Code System",
      "description" : "Hemoglobinopathy screening results for a Cord Blood Unit, taken from the ESB hemoglobinopathyScreeningCode. No standard terminology exists for this categorical result. The same system also holds the Observation.code, hemoglobinopathy-screening.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-hemoglobinopathy-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-hemoglobinopathy-observation"
      },
      "name" : "NMDP Hemoglobinopathy Screening Observation",
      "description" : "A CBU's hemoglobinopathy screening result. There is no LOINC code for this categorical result, so both\nObservation.code and the value use the NMDP hemoglobinopathy screening code system.\n\nFor ESB code D (Not Done) the API returns status cancelled with dataAbsentReason not-performed and no value. For U\n(Unknown) it returns status final with dataAbsentReason unknown and no value. All other codes, including CD and NC,\nare returned as valueCodeableConcept.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-hemoglobinopathy-screening-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-hemoglobinopathy-screening-vs"
      },
      "name" : "NMDP Hemoglobinopathy Screening Value Set",
      "description" : "Result values for the CBU hemoglobinopathy screening Observation. The D (Not Done) and U (Unknown) codes are never returned as a value. They are expressed as dataAbsentReason.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-nmdp-hla-gene-name.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/nmdp-hla-gene-name"
      },
      "name" : "NMDP HLA Gene Name Code System",
      "description" : "HGNC Gene IDs for HLA loci used in donor typing. Subset of HGNC relevant to NMDP operations.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-hla-gene-name-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-hla-gene-name-vs"
      },
      "name" : "NMDP HLA Gene Name Value Set",
      "description" : "HLA gene names (HGNC IDs) for loci typed in NMDP donor operations.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-hla-genotype.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-hla-genotype"
      },
      "name" : "NMDP HLA Genotype Observation",
      "description" : "A profile for HLA genotype observations. Each instance represents a genotype for a single HLA locus, expressed as a GL String built by the Donor API from the ESB preferred test result. The Observation.code uses a locus-specific LOINC code identifying which HLA gene was typed.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-hla-locus-loinc-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-hla-locus-loinc-vs"
      },
      "name" : "NMDP HLA Locus LOINC Value Set",
      "description" : "LOINC codes for HLA locus-specific high resolution typing observations used in NMDP donor and CBU payloads.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-nmdp-order-type.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/nmdp-order-type"
      },
      "name" : "NMDP Order Type Code System",
      "description" : "Order types for ServiceRequest.code, taken from the order-line serviceCode in the ESB order data.\nThe code is always the serviceCode value itself. The only serviceCode with a defined display is CT. For any other\nserviceCode (for example FSRCH, TB, IDM) the API returns the code with the same value as its display. Because\nthat set is open-ended, this code system is a fragment and lists only the confirmed entries.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nmdp-order-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nmdp-order-type-vs"
      },
      "name" : "NMDP Order Type Value Set",
      "description" : "Known order type codes from the NMDP Order Type code system. Bindings to this value set are extensible because the API can return other ESB serviceCode values.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nmdp-recipient-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nmdp-recipient-patient"
      },
      "name" : "NMDP Recipient Patient",
      "description" : "The transplant recipient, returned only on the `rid` path of the Donor API. The scope is\ndeliberately small: id (the recipient enterprise GUID), identifiers, birthDate and gender. The API\nreturns no recipient name, race, ethnicity, weight or HLA.",
      "exampleBoolean" : false
    }],
    "page" : {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
        "valueUrl" : "toc.html"
      }],
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "index.html"
        }],
        "nameUrl" : "index.html",
        "title" : "Home",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "conventions.html"
        }],
        "nameUrl" : "conventions.html",
        "title" : "Conventions",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "identifiers.html"
        }],
        "nameUrl" : "identifiers.html",
        "title" : "Identifiers",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "capability-statement.html"
        }],
        "nameUrl" : "capability-statement.html",
        "title" : "Capability Statement",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "order-workflow.html"
        }],
        "nameUrl" : "order-workflow.html",
        "title" : "Order Workflow",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "connecting-to-the-donor-api.html"
        }],
        "nameUrl" : "connecting-to-the-donor-api.html",
        "title" : "Connecting to the Donor API",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "security-and-privacy.html"
        }],
        "nameUrl" : "security-and-privacy.html",
        "title" : "Security and Privacy",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "related-specifications.html"
        }],
        "nameUrl" : "related-specifications.html",
        "title" : "Related Specifications",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "examples.html"
        }],
        "nameUrl" : "examples.html",
        "title" : "Examples",
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/maps"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "template/config"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
