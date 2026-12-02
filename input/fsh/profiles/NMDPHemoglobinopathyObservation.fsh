Profile: NMDPHemoglobinopathyObservation
Parent: Observation
Id: nmdp-hemoglobinopathy-observation
Title: "NMDP Hemoglobinopathy Screening Observation"
Description: """A CBU's hemoglobinopathy screening result. There is no LOINC code for this categorical result, so both
Observation.code and the value use the NMDP hemoglobinopathy screening code system.

For ESB code D (Not Done) the API returns status cancelled with dataAbsentReason not-performed and no value. For U
(Unknown) it returns status final with dataAbsentReason unknown and no value. All other codes, including CD and NC,
are returned as valueCodeableConcept."""

* status MS
* code 1..1 MS
* code = $fhir-nmdp-hemoglobinopathy#hemoglobinopathy-screening "Hemoglobinopathy screening"
* subject 1..1 MS
* subject only Reference(Patient)
* subject ^short = "The CBU this result belongs to"
* value[x] only CodeableConcept
* value[x] MS
* valueCodeableConcept from NMDPHemoglobinopathyScreeningVS (required)
* valueCodeableConcept ^short = "Screening result"
* dataAbsentReason MS
* dataAbsentReason ^short = "not-performed (code D) or unknown (code U)"
