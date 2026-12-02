# Conventions - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Conventions**

## Conventions

# Conventions

This page describes the naming conventions, namespace patterns, and file organization used in the NMDP Donor Patient Implementation Guide.

## Namespace Conventions

The Donor API is the source of truth for every system URI in this IG. NMDP FHIR artifacts use these prefixes:

| | | |
| :--- | :--- | :--- |
| Identifier systems | `http://nmdp.org/identifier/` | `http://nmdp.org/identifier/grid` |
| Code systems | `http://fhir.nmdp.org/CodeSystem/` | `http://fhir.nmdp.org/CodeSystem/order-type` |
| Extensions | `http://fhir.nmdp.org/StructureDefinition/` | `http://fhir.nmdp.org/StructureDefinition/donor-status` |

Profiles and other StructureDefinitions published in this IG use the IG canonical as their base:

```
http://fhir.nmdp.org/ig/donor-patient/StructureDefinition/<id>

```

The extension StructureDefinitions are an exception. Each sets its `url` explicitly to the `http://fhir.nmdp.org/StructureDefinition/` form because that is the URL the API emits.

## Naming Patterns

| | | | |
| :--- | :--- | :--- | :--- |
| Profile | PascalCase (`NMDPDonorPatient`) | kebab-case (`nmdp-donor-patient`) | `NMDPDonorPatient` |
| Extension | PascalCase (`DonorStatus`) | kebab-case (`donor-status`) | `DonorStatus` |
| CodeSystem | PascalCase +`CS`suffix (`NMDPDonorStatusCS`) | kebab-case (`nmdp-donor-status`) | `NMDPDonorStatusCS` |
| ValueSet | PascalCase +`VS`suffix (`NMDPDonorStatusVS`) | kebab-case +`-vs`suffix (`nmdp-donor-status-vs`) | `NMDPDonorStatusVS` |
| Example | `Example`prefix (`ExampleNMDPDonor`) | auto-generated from name | `ExampleNMDPDonor` |

## FSH File Organization

FSH source files are organized into subdirectories by artifact type:

```
input/fsh/
├── aliases.fsh          # Shared alias definitions
├── profiles/            # StructureDefinition profiles
│   └── NMDPDonorPatient.fsh
├── extensions/          # Extension definitions
│   └── DonorStatus.fsh
├── examples/            # Example instances
│   └── ExampleNMDPDonor.fsh
├── valuesets/           # ValueSet definitions
│   └── NMDPDonorStatus.fsh
└── codesystems/         # CodeSystem definitions
    └── NMDPDonorStatus.fsh

```

Each file contains a single primary artifact. File names match the FSH artifact name.

## Alias Usage

All canonical URIs referenced across FSH files are defined as aliases in `input/fsh/aliases.fsh`. This provides a single source of truth for system URIs and avoids hard-coding URLs in profile, extension, or example definitions.

### Identifier System Aliases

| | | |
| :--- | :--- | :--- |
| `$nmdp-id-rid` | `http://nmdp.org/identifier/rid` | Recipient ID |
| `$nmdp-id-grid` | `http://nmdp.org/identifier/grid` | NMDP GRID |
| `$nmdp-id-source-id` | `http://nmdp.org/identifier/source-id` | Donor source ID |
| `$nmdp-id-local-id` | `http://nmdp.org/identifier/local-id` | Recipient local ID |
| `$nmdp-id-cbu-source-id` | `http://nmdp.org/identifier/cbu-source-id` | CBU source ID |
| `$nmdp-id-matchsource-order` | `http://nmdp.org/identifier/matchsource-order` | MatchSource order number |
| `$nmdp-id-recipient-guid` | `http://nmdp.org/identifier/recipient-guid` | Recipient GUID, used in logical references |

### Code System Aliases

| | | |
| :--- | :--- | :--- |
| `$fhir-nmdp-order-type` | `http://fhir.nmdp.org/CodeSystem/order-type` | Order type (ESB serviceCode) |
| `$fhir-nmdp-hemoglobinopathy` | `http://fhir.nmdp.org/CodeSystem/hemoglobinopathy-screening-code` | CBU hemoglobinopathy screening |

### External System Aliases

| | | |
| :--- | :--- | :--- |
| `$loinc` | `http://loinc.org` | LOINC |
| `$sct` | `http://snomed.info/sct` | SNOMED CT |
| `$glstring` | `http://glstring.org` | GL String |
| `$ucum` | `http://unitsofmeasure.org` | UCUM |
| `$us-core-race` | `http://hl7.org/fhir/us/core/StructureDefinition/us-core-race` | US Core Race extension |
| `$us-core-ethnicity` | `http://hl7.org/fhir/us/core/StructureDefinition/us-core-ethnicity` | US Core Ethnicity extension |
| `$cdc-race-ethnicity` | `urn:oid:2.16.840.1.113883.6.238` | OMB race and ethnicity categories |
| `$data-absent-reason` | `http://terminology.hl7.org/CodeSystem/data-absent-reason` | Data absent reason |

When adding new canonical URIs, define an alias in `aliases.fsh` first, then reference it by alias name in all other FSH files.

