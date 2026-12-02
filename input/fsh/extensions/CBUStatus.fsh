Extension: CBUStatus
Id: cbu-status
Title: "CBU Status"
Description: "The registry status of a Cord Blood Unit (CBU) in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string (e.g., 'available')."
Context: Patient
* ^url = "http://fhir.nmdp.org/StructureDefinition/cbu-status"
* value[x] only string
* valueString 1..1
* valueString ^short = "CBU registry status"
* valueString ^definition = "The current registry status of the cord blood unit as a lowercase string. The same values as the donor status code system apply."
