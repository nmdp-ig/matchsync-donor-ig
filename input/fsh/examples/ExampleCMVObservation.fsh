Instance: ExampleDonorCMV
InstanceOf: NMDPCMVObservation
Usage: #example
Title: "Example Donor CMV Observation"
Description: "An example CMV IgG antibody observation for a donor (Negative)."
* status = #final
* code = $loinc#22244-8 "Cytomegalovirus IgG Ab [Presence] in Serum or Plasma"
* subject = Reference(ExampleNMDPDonor)
* valueCodeableConcept.text = "Negative"
