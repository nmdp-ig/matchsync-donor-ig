Instance: ExampleCBUHemoglobinopathy
InstanceOf: NMDPHemoglobinopathyObservation
Usage: #example
Title: "Example CBU Hemoglobinopathy Screening Observation"
Description: "A normal hemoglobinopathy screening result (code NM) for a Cord Blood Unit."
* status = #final
* code = $fhir-nmdp-hemoglobinopathy#hemoglobinopathy-screening "Hemoglobinopathy screening"
* subject = Reference(ExampleCBUPatient)
* valueCodeableConcept = $fhir-nmdp-hemoglobinopathy#NM "Normal (Hb F and A present)"
* valueCodeableConcept.text = "Normal (Hb F and A present)"
