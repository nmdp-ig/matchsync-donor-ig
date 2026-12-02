CodeSystem: NMDPOrderTypeCS
Id: nmdp-order-type
Title: "NMDP Order Type Code System"
Description: """Order types for ServiceRequest.code, taken from the order-line serviceCode in the ESB order data.
The code is always the serviceCode value itself. The only serviceCode with a defined display is CT. For any other
serviceCode (for example FSRCH, TB, IDM) the API returns the code with the same value as its display. Because
that set is open-ended, this code system is a fragment and lists only the confirmed entries."""
* ^url = "http://fhir.nmdp.org/CodeSystem/order-type"
* ^status = #active
* ^caseSensitive = true
* ^content = #fragment
* #CT "Confirmatory Typing" "Confirmatory typing order (ESB serviceCode CT)."
