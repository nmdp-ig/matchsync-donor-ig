Instance: ExampleNMDPDonor
InstanceOf: NMDPDonorPatient
Usage: #example
Title: "Example NMDP Donor"
Description: "An example donor returned on the grid path. The API returns the GRID as Patient.id and as an identifier, with no name."
* identifier[grid].system = $nmdp-id-grid
* identifier[grid].value = "6939DKM001392612726"
* gender = #male
* birthDate = "1985-03-15"
* extension[donorStatus].valueString = "available"
* extension[race].extension[ombCategory].valueCoding = $cdc-race-ethnicity#2106-3 "White"
* extension[race].extension[text].valueString = "White"
* extension[ethnicity].extension[ombCategory].valueCoding = $cdc-race-ethnicity#2186-5 "Not Hispanic or Latino"
* extension[ethnicity].extension[text].valueString = "Not Hispanic or Latino"
