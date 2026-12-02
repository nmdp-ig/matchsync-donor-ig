Extension: DonorStatus
Id: donor-status
Title: "Donor Status"
Description: "The registry status of a donor in the NMDP registry, derived from the ESB nmdpRegistryStatusCode. Conveyed as a lowercase string: 'available', 'active', 'temporarily unavailable', 'deleted' or 'not available'."
Context: Patient
* ^url = "http://fhir.nmdp.org/StructureDefinition/donor-status"
* value[x] only string
* valueString 1..1
* valueString ^short = "Donor registry status"
* valueString ^definition = "The current registry status of the donor as a lowercase string. See the NMDP Donor Status code system for the values the Donor API emits."
