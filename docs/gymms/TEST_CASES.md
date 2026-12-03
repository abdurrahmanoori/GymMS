# Acceptance and regression tests

Each case is a release requirement, not yet verified. Implement pure unit, actual SQLite/Drift integration, widget and native smoke tests. Use deterministic dates and fixtures.

| ID | Scenario | Expected |
|---|---|---|
| S01 | 60/120-minute or overnight slot | rejected |
| S02 | Adjacent slots, including 22:30–24:00 | valid |
| S03 | Overlapping slot definitions or revision | reject or require explicit resolution |
| B01 | Same court/date overlapping active reservation, different slot IDs | reject DB write and no invoice/payment side effects |
| B02 | Different courts, same time | both valid |
| B03 | Cancel then rebook | history retained, occupancy released |
| B04 | Closed court or disabled schedule | booking rejected |
| B05 | Closure with existing reservation | report conflicts, no silent cancellation |
| B06 | One-time no-show waiver/partial/full | correct adjustment and audit |
| B07 | Attempt direct date transfer | denied |
| P01 | Friday evening exact rule vs weekday/slot/general | deterministic priority |
| P02 | Overlapping same-selector price intervals including null | rejected |
| P03 | Change tariff after booking | previous charge unchanged |
| P04 | Price rule effective at play date not creation | correct snapshot |
| C01 | 12-session recurrence | exactly 12 chronologically ordered occurrences |
| C02 | Calendar month with 13+ weekly sessions | actual count, not 4-week assumption |
| C03 | Solar Hijri month boundary/leap year | actual calendar dates |
| C04 | One conflicting occurrence | no contract, sessions, invoice or deposit created |
| C05 | Contract no-show | one consumed, no replacement or new invoice |
| C06 | Mixed courts/times, self-overlap, invalid schedule | valid mixed accepted; overlaps rejected |
| C07 | Renewal | new linked contract; previous unchanged |
| F01 | Partial and delayed payments | correct due |
| F02 | Multiple invoices/payments | correct allocations; customer matching |
| F03 | Overpayment | credit, not negative invoice balance |
| F04 | Cancellation of paid invoice | allocation reversal + credit, optional refund |
| F05 | Refund/allocate beyond remaining capacity | rejected atomically |
| F06 | Duplicate operation ID/retry | no duplicate monetary event |
| F07 | Contract child booking billing | rejected |
| F08 | Odd minor-unit allocation across sessions | sum exactly negotiated total |
| F09 | Expense correction and historical cutoff | accurate net cash flow and audit |
| A01 | Operator attempts unauthorized service directly | denied, no writes |
| A02 | Last active Admin deactivation | denied |
| A03 | Fresh setup, login wrong/right password, restart | no default login, correct identity, durable data |
| A04 | Role/user disabled mid-session | access revoked |
| D01 | Upgrade existing database | data preserved, FK integrity |
| D02 | WAL active consistent backup and restore | valid snapshot, all committed records |
| D03 | Corrupted/incompatible backup | reject without losing current DB |
| U01 | Dari/Pashto RTL and English LTR | readable, no overflow, correct labels |
| U02 | Switch calendar and language independently | same underlying date |
| U03 | Offline fresh setup and booking/payment on Android/Windows | works without network, survives restart |
| U04 | Production release | no demo login, fake records or cloud configuration dependency |

For each failure test assert unchanged related tables, not just a UI error. Reconcile invoice/cash/credit equations after every financial scenario. Test backup restore on target platforms before release.
