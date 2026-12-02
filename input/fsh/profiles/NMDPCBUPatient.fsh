Profile: NMDPCBUPatient
Parent: Patient
Id: nmdp-cbu-patient
Title: "NMDP Cord Blood Unit (CBU) Patient"
Description: """A Cord Blood Unit (CBU) in the NMDP registry, as returned by the Donor API. A CBU is not a
real person. On the `cbuid` path the Patient.id is the CBU source ID and the same value is returned as
the cbu-source-id identifier. On the `rid` path, associated CBUs are identified only by their
enterprise GUID in Patient.id and carry no cbu-source-id. The API does not return a name, so this
profile does not require one (see ADR-0007)."""

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice on identifier system"
* identifier contains
    cbuSourceId 0..1 MS and
    sourceId 0..* MS
* identifier[cbuSourceId].system 1..1
* identifier[cbuSourceId].system = $nmdp-id-cbu-source-id
* identifier[cbuSourceId].value 1..1
* identifier[cbuSourceId] ^short = "CBU Source ID"
* identifier[cbuSourceId] ^definition = "The source identifier for the cord blood unit. System: http://nmdp.org/identifier/cbu-source-id. Present on the cbuid path."
* identifier[sourceId].system 1..1
* identifier[sourceId].system = $nmdp-id-source-id
* identifier[sourceId].value 1..1
* identifier[sourceId] ^short = "Source ID"
* identifier[sourceId] ^definition = "A source ID. Returned only when the ESB identifier has qualifier 1 and a business-partner GUID other than the sentinel value. The API applies the same rule to CBUs and donors. System: http://nmdp.org/identifier/source-id"
* gender MS
* birthDate MS
* extension contains
    $us-core-race named race 0..1 MS and
    $us-core-ethnicity named ethnicity 0..1 MS and
    CBUStatus named cbuStatus 0..1 MS
* extension[cbuStatus] ^short = "CBU registry status"
* extension[cbuStatus] ^definition = "The CBU's registry status as a lowercase string (for example, available). Omitted when the status is unmapped."
