# Business rules

Rules labeled MUST are baseline invariants. Proposed business policies are identified in [DECISIONS](DECISIONS.md).

## Courts and schedules (BR-S)
- BR-S01: Each court belongs to the single installation; playersPerTeam is a positive integer, not limited to 5 and 7. Inactive courts cannot receive new bookings.
- BR-S02: Represent local times in minutes since midnight; 0 <= start < end <= 1440; end - start = 90. The end is exclusive; 06:00–07:30 and 07:30–09:00 are adjacent, not overlapping. No overnight slots.
- BR-S03: Generate full slots within configured hours; reject or explicitly show any leftover interval, never create a shorter slot. Gaps are permitted.
- BR-S04: Effective-dated schedule versions must not overlap for a court/date. Do not mutate referenced slot time/court identity; retire and create new definitions. Reject new schedules conflicting with existing future bookings until explicitly resolved.
- BR-S05: Closures may cover a court/date range or selected interval; no new booking may overlap a closure. Creating a closure must report affected reservations and require explicit resolution, never silently cancel.
- BR-S06: Occupancy identity is court + local date + actual interval, not merely slot ID. A partial unique index catches duplicate starts; transaction-level checks and DB triggers catch overlaps across slot revisions and closures.

## One-time booking (BR-B)
- BR-B01: Choose date, court, available slot and customer, resolve tariff, apply authorized discount, confirm charge and optional deposit. Recheck on save; booking, invoice and optional payment commit together or roll back.
- BR-B02: Reserved -> Completed / NoShow / Cancelled. Terminal outcomes are not casually overwritten; corrections require explicit audited operation. Past reserved bookings remain unresolved until reviewed; do not automatically assume a no-show or payment.
- BR-B03: Cancelled bookings release occupancy; retain the record and reason. Completed/NoShow retain historical occupancy. No direct rescheduling to another date or slot; do not disguise a transfer as a silent edit. A separate new reservation is independent.
- BR-B04: One-time no-show may be waived, partially charged or fully charged by authorized staff; record reason, final charge and financial adjustment.
- BR-B05: Payment status and booking status are independent. Unpaid customers may reserve with visible debt warning (proposed default). Deposits optional.

## Recurring contract (BR-C)
- BR-C01: DateRange contract has inclusive start/end, or SessionCount contract has start and positive target count, derived end. A calendar month uses the chosen calendar's actual month boundaries; do not assume 4 weeks.
- BR-C02: Each weekly rule specifies weekday (ISO Mon=1..Sun=7), court slot; multiple different slots/courts and days are allowed; duplicate rules rejected.
- BR-C03: Generate concrete bookings in chronological order, including exact dates within inclusive range or first N eligible scheduled occurrences from the start. Validate slots effective on those dates. Conflicts (including closures) must be shown; do not silently skip them to reach N. Reject whole contract until resolved. Reject self-overlap; require at least one session. Bound generation with a documented operational maximum.
- BR-C04: Preview occurrences, conflict list, count, end date, standard total, negotiated charge and deposit. Revalidate inside one write transaction; insert contract, rules, all bookings, invoice and optional payment atomically.
- BR-C05: Contract-owned booking has one parent and no duplicate independent charge. Completed and NoShow consume one session each; customer no-show cannot be carried over. Cancellation/closure settlement is distinct; see Decisions.
- BR-C06: Renew using a new contract linked to previous contract; validate conflicts. No open-ended recurrence. Never retroactively change historical rules, dates or price.
- BR-C07: Track consumed, cancelled, upcoming and unresolved past sessions separately; do not infer contract completion from payment or elapsed date alone. Early termination releases future sessions only after authorized settlement; preserve history.

## Customer and reporting
One customer is the payer/contact, optionally a team name, not a roster. Phone optional proposed default, searchable and normalized without losing display value. Do not hard-delete referenced data. Keep operational status, outstanding invoices, cash collected and occupancy separate; see [Finance](FINANCIAL_DESIGN.md).
