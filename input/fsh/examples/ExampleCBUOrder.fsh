Instance: ExampleCBUOrder
InstanceOf: NMDPCBUOrder
Usage: #example
Title: "Example CBU Order (rid path)"
Description: "An example CBU order returned on the rid path. Both the subject (recipient) and the performer (CBU) are literal references to Patients in the Bundle. The code is an ESB serviceCode returned as-is, with the code and display equal."
* identifier[matchsourceOrder].system = $nmdp-id-matchsource-order
* identifier[matchsourceOrder].value = "MS-ORD-2026-99887"
* status = #active
* intent = #order
* code = $fhir-nmdp-order-type#FSRCH "FSRCH"
* subject = Reference(ExampleRecipientPatient)
* performer = Reference(ExampleCBUPatient)
* authoredOn = "2026-08-01"
* occurrenceDateTime = "2026-08-10"
