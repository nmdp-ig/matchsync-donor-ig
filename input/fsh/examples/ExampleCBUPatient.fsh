Instance: ExampleCBUPatient
InstanceOf: NMDPCBUPatient
Usage: #example
Title: "Example CBU Patient"
Description: "An example Cord Blood Unit (CBU) returned on the cbuid path. The API returns the CBU source ID as Patient.id and as the cbu-source-id identifier, with no name."
* identifier[cbuSourceId].system = $nmdp-id-cbu-source-id
* identifier[cbuSourceId].value = "994344845"
* gender = #female
* birthDate = "2018-04-15"
* extension[cbuStatus].valueString = "available"
* extension[race].extension[ombCategory].valueCoding = $cdc-race-ethnicity#2054-5 "Black or African American"
* extension[race].extension[text].valueString = "Black or African American"
* extension[ethnicity].extension[ombCategory].valueCoding = $cdc-race-ethnicity#2186-5 "Not Hispanic or Latino"
* extension[ethnicity].extension[text].valueString = "Not Hispanic or Latino"
