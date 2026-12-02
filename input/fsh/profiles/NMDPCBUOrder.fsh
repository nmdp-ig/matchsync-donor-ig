Profile: NMDPCBUOrder
Parent: ServiceRequest
Id: nmdp-cbu-order
Title: "NMDP CBU Order"
Description: """A Cord Blood Unit (CBU) order, returned as a ServiceRequest. The API emits one ServiceRequest per
order. ServiceRequest.code is the first non-blank serviceCode on the customer order line items (then the
fulfillment order line items), returned as-is, so it is not limited to the codes in the NMDP Order Type code system.

ServiceRequest.performer references the CBU Patient. The subject follows the same rules as the donor order: a
logical recipient-guid reference on the `cbuid` path, or a literal Patient reference on the `rid` path."""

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
* code MS
* code from NMDPOrderTypeVS (extensible)
* code ^short = "Order type (ESB serviceCode, returned as-is)"
* code ^definition = "The first non-blank serviceCode on the order. The code and display are the same value unless a display is defined in the NMDP Order Type code system. Omitted if no serviceCode is present."
* subject 1..1 MS
* subject only Reference(Patient)
* subject ^short = "The recipient, or the CBU when the order has no recipientGuid"
* subject ^definition = "On the cbuid path, a logical reference to the recipient: type Patient, identifier under http://nmdp.org/identifier/recipient-guid. On the rid path, a literal reference to the recipient Patient in the Bundle. If the order carries no recipientGuid, the CBU Patient."
* performer 0..* MS
* performer only Reference(Patient)
* performer ^short = "The CBU Patient"
* performer ^definition = "The CBU Patient this order is for. Omitted when the CBU is already the subject."
* authoredOn MS
* authoredOn ^short = "Order open date"
* authoredOn ^definition = "The customer order's open date, falling back to its entry date. Date only (YYYY-MM-DD). Omitted if neither is present."
* occurrenceDateTime MS
* occurrenceDateTime ^short = "Earliest fulfillment tracking date"
* occurrenceDateTime ^definition = "The earliest fulfillment order tracking date of any serviceCode. Date only (YYYY-MM-DD). Omitted if there is no tracking date."
