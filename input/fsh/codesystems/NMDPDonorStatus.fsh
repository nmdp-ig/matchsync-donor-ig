CodeSystem: NMDPDonorStatusCS
Id: nmdp-donor-status
Title: "NMDP Donor Status"
Description: """Registry status values emitted by the Donor API for donors and CBUs. The API maps the
ESB nmdpRegistryStatusCode to these lowercase strings (AV, AC, TU, DE, NA). In API payloads the
value is conveyed as a valueString on the donor-status (or cbu-status) extension."""
* ^caseSensitive = true
* ^content = #complete
* ^url = "http://fhir.nmdp.org/CodeSystem/donor-status"
* #available "available" "Donor or CBU is available for search and further workup (ESB code: AV)."
* #active "active" "Donor or CBU is active on a search for a specific patient (ESB code: AC)."
* #"temporarily unavailable" "temporarily unavailable" "Donor is temporarily unavailable (ESB code: TU)."
* #deleted "deleted" "Donor or CBU has been removed from the registry (ESB code: DE)."
* #"not available" "not available" "Donor or CBU is not available (ESB code: NA)."
