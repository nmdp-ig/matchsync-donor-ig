Instance: ExampleDonorNoGrid
InstanceOf: NMDPDonorPatient
Usage: #example
Title: "Example Donor Without Identifier (rid path)"
Description: "An associated donor returned on the rid path. The API identifies it only by its enterprise GUID in Patient.id and returns no identifier."
* gender = #female
* birthDate = "1998-11-02"
* extension[donorStatus].valueString = "active"
