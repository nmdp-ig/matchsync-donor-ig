Profile: NMDPDonorPatient
Parent: Patient
Id: nmdp-donor-patient
Title: "NMDP Donor Patient"
Description: """A hematopoietic cell donor registered in the NMDP registry, as returned by the Donor API.

On the `grid` path the Patient.id is the GRID and the GRID is returned as an identifier. On the `rid`
path, associated donors are identified only by their enterprise GUID in Patient.id and carry no
identifier. The API does not return a name, address or contact details, so this profile does not
require them (see ADR-0007)."""

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice on identifier system"
* identifier contains
    grid 0..1 MS and
    sourceId 0..* MS
* identifier[grid].system 1..1
* identifier[grid].system = $nmdp-id-grid
* identifier[grid].value 1..1
* identifier[grid] ^short = "Donor GRID"
* identifier[grid] ^definition = "The NMDP GRID. System: http://nmdp.org/identifier/grid. Present on the grid path."
* identifier[sourceId].system 1..1
* identifier[sourceId].system = $nmdp-id-source-id
* identifier[sourceId].value 1..1
* identifier[sourceId] ^short = "Donor source ID"
* identifier[sourceId] ^definition = "The donor's source ID. Returned only when the ESB identifier has qualifier 1 and a business-partner GUID other than the sentinel value. System: http://nmdp.org/identifier/source-id"
* gender MS
* birthDate MS
* extension contains
    $us-core-race named race 0..1 MS and
    $us-core-ethnicity named ethnicity 0..1 MS and
    DonorStatus named donorStatus 0..1 MS
* extension[donorStatus] ^short = "Donor registry status"
* extension[donorStatus] ^definition = "The donor's registry status as a lowercase string (available, active, temporarily unavailable, deleted, not available). Omitted when the status is unmapped."
