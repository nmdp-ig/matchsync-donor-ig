Instance: ExampleDonorOrder
InstanceOf: NMDPDonorOrder
Usage: #example
Title: "Example Donor CT Order (grid path)"
Description: "An example confirmatory typing order returned on the grid path. The recipient is not in the Bundle, so the subject is a logical reference by recipient GUID. The performer is the donor."
* identifier[matchsourceOrder].system = $nmdp-id-matchsource-order
* identifier[matchsourceOrder].value = "MS-ORD-2026-44321"
* status = #active
* intent = #order
* code = NMDPOrderTypeCS#CT "Confirmatory Typing"
* subject.type = "Patient"
* subject.identifier.system = $nmdp-id-recipient-guid
* subject.identifier.value = "0f2c4b0e8a1d4c6f9d3e5a7b1c2d3e4f"
* performer = Reference(ExampleNMDPDonor)
* authoredOn = "2026-07-01"
* occurrenceDateTime = "2026-07-20"
