Profile: NMDPRecipientPatient
Parent: Patient
Id: nmdp-recipient-patient
Title: "NMDP Recipient Patient"
Description: """The transplant recipient, returned only on the `rid` path of the Donor API. The scope is
deliberately small: id (the recipient enterprise GUID), identifiers, birthDate and gender. The API
returns no recipient name, race, ethnicity, weight or HLA."""

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice on identifier system"
* identifier contains
    rid 0..1 MS and
    localId 0..1 MS
* identifier[rid].system 1..1
* identifier[rid].system = $nmdp-id-rid
* identifier[rid].value 1..1
* identifier[rid] ^short = "Recipient ID (RID)"
* identifier[rid] ^definition = "The recipient ID. Derived from the ESB identifier with qualifier 1 and the sentinel business-partner GUID. System: http://nmdp.org/identifier/rid"
* identifier[localId].system 1..1
* identifier[localId].system = $nmdp-id-local-id
* identifier[localId].value 1..1
* identifier[localId] ^short = "Transplant center local ID"
* identifier[localId] ^definition = "The recipient's local ID at the transplant center. Derived from the ESB identifier with qualifier 1 and a non-sentinel business-partner GUID. System: http://nmdp.org/identifier/local-id"
* gender MS
* birthDate MS
