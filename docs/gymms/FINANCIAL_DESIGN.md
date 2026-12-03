# Financial design

## Accounting scope
Operational receivables and cash flow, not a general ledger or full accrual accounting. Separate Booking (service), Invoice (obligation), Payment (cash), Allocation (settlement), Adjustment (charge correction), Refund (cash returned) and Expense (cash outflow). All money is integer minor units; currency AFN. Nonnegative original charges/payments; signed adjustment amounts. Use checked arithmetic and deterministic rounding.

## Billing
One invoice for each one-time booking; one invoice for each activated recurring contract. InvoiceItems identify exactly one source (booking OR contract), uniquely for the original charge. Contract child bookings never create invoice items. Invoices may be created before play; this is billed amount, not necessarily earned revenue. Optional deposit and partial payments; payment can be received later. No duplicate submission on retries; unique operation ID/idempotency key for financial writes.

## Balances
Net invoice = sum(item base - item discount) + sum(posted adjustments).
Net cash receipt = posted payment amount - posted refunds.
Outstanding invoice = net invoice - sum(active allocation amounts).
Unallocated customer credit = net cash receipts - active allocations (aggregate by customer).
Customer net balance = total net invoices - total net cash receipts; show debt and credit separately, not only net. Unpaid/PartiallyPaid/Paid derive from net due and applied allocations, not independent editable flags. Zero net invoice is settled. Allocate payments only to invoices for same customer. Do not exceed net payment or net invoice; no negative allocations or negative net invoice. Multiple invoices per payment and multiple payments per invoice supported. Explicitly show allocation preview; default oldest outstanding invoice first (proposed).

## Corrections
Never hard-delete posted financial records. Changes use append-only adjustments, allocation reversals (linked to original) and refunds; permission, reason, actor, timestamps required. If cancellation reduces invoice below allocations, reverse excess allocations in same transaction to create credit, then optionally refund credit. Refund cannot exceed remaining refundable/unallocated cash of source payment; reverse allocations explicitly first if necessary. Expense corrections use reversal plus replacement. Do not record both discount line and same discount twice. Audit all financial writes atomically.

## Example (AFN)
Contract standard 12,000 less 2,000 discount = 10,000; additional booking 1,500; received 4,000 + 3,000 = 7,000. Net billed 11,500, outstanding 4,500 if fully allocated. A 500 waiver reduces net billed to 11,000 and outstanding to 4,000. If an invoice already paid in full is waived, excess allocation becomes credit; a refund is a separate cash event.

## Expenses and reports
Category, amount, date, description, optional court, actor; default categories electricity, rent, payroll, maintenance, water/cleaning, equipment. Paid expense in v1, not payable accounting. Date-filter reports: billed amount (invoice/adjustment posting date), net cash receipts (payment/refund date), expenses (expense/reversal date), net cash flow = receipts - expenses. Outstanding as of selected date using transactions posted through cutoff; not simply current balance. Utilization = completed sessions / usable court slots; reserved occupancy separately; exclude closures and nonoperating slots from denominator. Never label cash flow as profit. Customer statement chronological with running balance and linked documents.
