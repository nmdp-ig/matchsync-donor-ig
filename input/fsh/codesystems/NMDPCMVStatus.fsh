CodeSystem: NMDPCMVStatusCS
Id: nmdp-cmv-status
Title: "NMDP CMV Status Code System"
Description: "Text-based CMV IgG antibody presence values emitted by the Donor API for donors and CBUs. ESB cmvStatus N maps to Negative and P maps to Positive. Other ESB values are omitted."
* ^url = "http://fhir.nmdp.org/CodeSystem/cmv-status"
* ^status = #active
* ^caseSensitive = false
* ^content = #complete
* #Positive "Positive" "CMV IgG antibody detected (ESB code: P)."
* #Negative "Negative" "CMV IgG antibody not detected (ESB code: N)."
