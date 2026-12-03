# Pricing engine

## Tariff inputs
Court, optional slot, optional weekday, effective date range (inclusive start, exclusive end; null end means open), nonnegative integer minor-unit amount. Each court has base fallback price. All amounts AFN (100 pul = 1 AFN), no floating point. Day-of-week ISO 1–7; Friday = 5. Prices are absolute, not additive modifiers.

## Deterministic resolution
Resolve using the actual local date of play, not the creation date. Filter to court, active/effective rows, matching nullable selectors. Priority highest to lowest:
1. Court + exact weekday + exact slot.
2. Court + exact weekday (any slot).
3. Court + exact slot (any weekday).
4. Court + any weekday + any slot.
5. Court default price.
The weekday-over-slot tie-break is a delegated design default. Prevent intersecting effective intervals for identical selectors (including NULL values); a naive SQLite UNIQUE with nullable columns is insufficient. Validate slot ownership and schedule validity. Reject ambiguity, never pick arbitrary latest row. Future price revisions close old validity and add new rows atomically; no historical recalculation.

## Example (illustrative AFN)
Court A 5-a-side default 800; A evening 1000; A Friday 1200; A Friday evening 1500; B 7-a-side default 1200. A Friday evening resolves 1500, A Friday morning 1200, A ordinary evening 1000. B independent.

## Snapshots and contracts
One-time booking stores tariff rule ID (nullable fallback), base, authorized discount, final price, override reason where needed. Invoice item stores final immutable charge. Recurring agreement stores sum of individual tariff snapshots as reference amount; negotiated total/discount is fixed at activation, one invoice per contract. If an agreed total is allocated to individual sessions for cancellation calculations, use deterministic integer allocation with remainder distributed in chronological order; sum must equal agreed total. Individual contract bookings are not invoiced again.
Discount fixed amount or percentage expressed as integer basis points, calculated once with documented half-up rounding; 0 <= discount <= base. Manual override requires pricing override permission and audit reason; no negative charge. Price matrix UI supports bulk selection of days/slots, effective date and conflict preview in one transaction.
