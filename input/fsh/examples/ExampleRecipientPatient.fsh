Instance: ExampleRecipientPatient
InstanceOf: NMDPRecipientPatient
Usage: #example
Title: "Example Recipient Patient"
Description: "An example recipient returned on the rid path. The API returns the recipient enterprise GUID as Patient.id, the RID and local ID as identifiers, birthDate and gender. It returns no name."
* identifier[rid].system = $nmdp-id-rid
* identifier[rid].value = "7216153"
* identifier[localId].system = $nmdp-id-local-id
* identifier[localId].value = "3228174"
* gender = #female
* birthDate = "1975-06-20"
