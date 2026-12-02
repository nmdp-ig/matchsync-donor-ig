# Order Workflow - NMDP Donor Patient Implementation Guide v0.1.0

* [**Table of Contents**](toc.md)
* **Order Workflow**

## Order Workflow

# Order Workflow

This page describes how the Donor API represents orders. Each order the caller's transplant center is authorized to see is returned as a [ServiceRequest](http://hl7.org/fhir/R4/servicerequest.html) in the response Bundle.

## Which orders are returned

The API reads the subject's orders from the ESB and keeps only those whose customer business-partner GUID belongs to one of the caller's transplant centers. The subject's Patient and Observations are returned only when at least one order remains. See the [Capability Statement](capability-statement.md).

## Donor orders

[`NMDPDonorOrder`](StructureDefinition-nmdp-donor-order.md) is emitted only when the order's customer order has a line item with `serviceCode` `CT` (Confirmatory Typing). An order without a `CT` line item produces no donor ServiceRequest.

| | |
| :--- | :--- |
| `status`/`intent` | Fixed to`active`and`order`. The ESB`orderStatusCode`is not mapped. |
| `identifier` | The order number from the customer order header, or from the fulfillment header when absent. System`http://nmdp.org/identifier/matchsource-order`. |
| `code` | `CT`, "Confirmatory Typing" |
| `authoredOn` | The customer order open date, or the entry date when absent. Date only. |
| `occurrenceDateTime` | The earliest fulfillment order tracking date whose`serviceCode`is`TB`. Date only. Omitted if none. |
| `subject`and`performer` | See below |

## CBU orders

[`NMDPCBUOrder`](StructureDefinition-nmdp-cbu-order.md) is emitted once per order. The `code` is the first non-blank `serviceCode` on the customer order line items, then on the fulfillment order line items. It is not limited to `CT`. The `occurrenceDateTime` is the earliest fulfillment tracking date of any service code.

## Order type codes

`ServiceRequest.code` uses the [NMDP Order Type code system](CodeSystem-nmdp-order-type.md) (`http://fhir.nmdp.org/CodeSystem/order-type`). The code is always the ESB `serviceCode`. The only code with a defined display is `CT`, "Confirmatory Typing". For any other service code, such as `FSRCH`, `TB` or `IDM`, the display is the code itself. Because the set of service codes is open, the code system is a fragment and the binding on the CBU order is extensible.

## Subject and performer

The recipient is not always in the Bundle, so the references depend on the entry point:

| | | |
| :--- | :--- | :--- |
| `grid`or`cbuid`, order has a`recipientGuid` | A logical reference:`type``Patient`and an`identifier`under`http://nmdp.org/identifier/recipient-guid` | The donor or CBU Patient in the Bundle |
| `grid`or`cbuid`, no`recipientGuid` | The donor or CBU Patient in the Bundle | Omitted |
| `rid` | The recipient Patient in the Bundle | The donor or CBU Patient in the Bundle |

## Examples

* [`ExampleDonorOrder`](ServiceRequest-ExampleDonorOrder.md), a confirmatory typing order on the grid path
* [`ExampleCBUOrder`](ServiceRequest-ExampleCBUOrder.md), a CBU order on the rid path

