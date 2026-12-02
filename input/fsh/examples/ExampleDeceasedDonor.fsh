Instance: ExampleDeceasedDonor
InstanceOf: NMDPDonorPatient
Usage: #example
Title: "Example Deleted Donor"
Description: "A donor whose registry status is deleted (ESB code DE), demonstrating the donor-status extension."
* identifier[grid].system = $nmdp-id-grid
* identifier[grid].value = "3553DKM004182337541"
* gender = #male
* birthDate = "1970-04-10"
* extension[donorStatus].valueString = "deleted"
