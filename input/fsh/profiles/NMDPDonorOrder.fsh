Profile: NMDPDonorOrder
Parent: ServiceRequest
Id: nmdp-donor-order
Title: "NMDP Donor Order"
Description: """A donor order, returned as a ServiceRequest. The API emits a donor ServiceRequest only for an order
whose customer order has a line item with serviceCode CT (Confirmatory Typing).

ServiceRequest.performer references the donor Patient. On the `grid` path the recipient is not in the Bundle, so
ServiceRequest.subject is a logical reference: type Patient with an identifier under the recipient-guid system. If
the order has no recipientGuid, the subject is the donor Patient and performer is omitted. On the `rid` path both
subject and performer are literal references to Patients in the Bundle."""

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    matchsourceOrder 0..1 MS
* identifier[matchsourceOrder].system 1..1
* identifier[matchsourceOrder].system = $nmdp-id-matchsource-order
* identifier[matchsourceOrder].value 1..1
* identifier[matchsourceOrder] ^short = "MatchSource order number"
* identifier[matchsourceOrder] ^definition = "The order number from the customer order header (or the fulfillment header when absent). Omitted if neither is present. System: http://nmdp.org/identifier/matchsource-order"
* status = #active
* intent = #order
* code 1..1 MS
* code = NMDPOrderTypeCS#CT "Confirmatory Typing"
* code ^short = "Confirmatory Typing (serviceCode CT)"
* subject 1..1 MS
* subject only Reference(Patient)
* subject ^short = "The recipient, or the donor when the order has no recipientGuid"
* subject ^definition = "On the grid path, a logical reference to the recipient: type Patient, identifier under http://nmdp.org/identifier/recipient-guid. On the rid path, a literal reference to the recipient Patient in the Bundle. If the order carries no recipientGuid, the donor Patient."
* performer 0..* MS
* performer only Reference(Patient)
* performer ^short = "The donor Patient"
* performer ^definition = "The donor Patient this order is for. Omitted when the donor is already the subject."
* authoredOn MS
* authoredOn ^short = "Order open date"
* authoredOn ^definition = "The customer order's open date, falling back to its entry date. Date only (YYYY-MM-DD). Omitted if neither is present."
* occurrenceDateTime MS
* occurrenceDateTime ^short = "Completion date (earliest TB tracking date)"
* occurrenceDateTime ^definition = "The earliest fulfillment order tracking date whose serviceCode is TB. Date only (YYYY-MM-DD). Omitted if no TB tracking date exists."
