# Database design (logical schema)

SQLite via Drift; one database per gym. Not executable DDL yet. Use integer primary keys, foreign keys enabled on every connection, restrictive deletes for historical references, stable text codes for enums (not ordinal values), NOT NULL unless marked ?. Business dates YYYY-MM-DD Gregorian local date (not UTC midnight); audit instants UTC; local schedule minutes 0..1440. Store AFN minor units as integers. All mutable records have createdAt/updatedAt as appropriate; important writes include actor and operation ID. Avoid stored derived balances.

## Tables (logical names)
| Table | Key fields and relations |
|---|---|
| GymSettings | singleton id, name, phone?, address?, logo?, currency AFN, timezone Asia/Kabul, default locale/calendar |
| Courts | id, name, playersPerTeam, defaultPriceMinor, description?, isActive |
| CourtSchedules | id, courtId FK, effectiveFrom, effectiveTo? exclusive, operating hours/weekday definitions |
| TimeSlots | id, scheduleId FK, weekday? (null = all days), startMinute, endMinute, isActive |
| CourtClosures | id, courtId FK, startDate, endDate inclusive, startMinute?, endMinute?, reason, actor |
| PricingRules | id, courtId FK, timeSlotId?, dayOfWeek?, priceMinor, effectiveFrom, effectiveTo?, isActive |
| Customers | id, fullName, phone?, normalizedPhone?, teamName?, address?, notes?, isActive |
| RecurringBookings | id, customerId FK, type date_range/session_count, startDate, endDate, sessionCount, baseMinor, discountMinor, finalMinor, calendarBasis, status, previousContractId?, actor |
| RecurringBookingRules | id, contractId FK, weekday, timeSlotId FK |
| Bookings | id, customerId FK, courtId FK, timeSlotId FK, contractId?, localDate, startMinute, endMinute, tariffRuleId?, baseMinor, discountMinor, finalMinor, allocatedContractMinor?, status, outcomeReason?, actor |
| Invoices | id, customerId FK, invoiceNumber unique, invoiceDate, dueDate?, lifecycle state, actor |
| InvoiceItems | id, invoiceId FK, bookingId? FK, contractId? FK, description, baseMinor, discountMinor |
| InvoiceAdjustments | id, invoiceId FK, signedAmountMinor, reason, postedAt, actor |
| Payments | id, customerId FK, amountMinor, paymentDate, method, reference?, actor |
| PaymentAllocations | id, paymentId FK, invoiceId FK, amountMinor, postedAt, actor |
| AllocationReversals | id, allocationId FK, amountMinor, reason, postedAt, actor |
| Refunds | id, paymentId FK, amountMinor, refundDate, reason, actor |
| ExpenseCategories | id, name, isActive |
| Expenses | id, categoryId FK, courtId?, amountMinor, expenseDate, description, actor, reversesExpenseId? unique |
| Users | id, username, normalizedUsername unique, displayName, passwordHashEnvelope, roleId FK, isActive |
| Roles | id, code unique, name, isSystem |
| Permissions | id, code unique, description |
| RolePermissions | roleId FK, permissionId FK, composite PK |
| AuditLogs | id, actorId?, action, entityType, entityId?, reason?, safe change details, timestampUtc, operationId |
| Operations | operationId unique, kind, result reference, createdAt (idempotency) |

Schedules may be represented by a normalized child weekday table if necessary; maintain nonoverlap for effective schedule per court/date/weekday. The previous conversation's initial entity count was illustrative; this design adds schedule revisions, allocation reversals and idempotency for correctness. CourtId and interval snapshots in Bookings are intentional denormalization: verify they match the immutable slot on insertion.

## Constraints and indexes
- Slot CHECK start >= 0 AND end <= 1440 AND end - start = 90; court capacity > 0; date range order; money checks and nonempty names. Slot weekday ISO 1..7 or null. Overlap interval test: existing.start < new.end AND new.start < existing.end.
- Partial UNIQUE on bookings(court_id, local_date, start_minute) WHERE status IN ('reserved','completed','no_show'); additional INSERT/UPDATE trigger on overlapping occupied intervals across slot IDs. Validate closures and schedule dates inside the same transaction; closure writes reject unresolved conflicts. Cancelled records excluded. A uniqueness constraint only on slotId is insufficient across revisions.
- Enforce matching court/slot/schedule and customer/contract (composite FK or triggers). InvoiceItems XOR booking/contract, unique original charge per source; reject contract child billing. Allocation/reversal/refund aggregate caps via transactional service checks and DB triggers where practicable.
- Price rule equality of nullable selectors using null-safe comparison, reject overlapping effective ranges at same specificity/key. Do not rely on UNIQUE with nullable columns.
- Index FKs and query paths: booking date/court/status, customer/date, contract/date, price court/slot/day/effective dates, invoice customer/date, payment customer/date, expenses date/category, audit entity/time. Validate query plans when data grows.
- Database writes use a single managed connection/transaction boundary; never perform network or user interaction inside transaction. Retry safe operations only; return domain conflict on constraint failure.

## Migration and lifecycle
Drift schemaVersion increments with each schema change; export schema snapshots and test migration from every supported release, preserving IDs and history. Enable foreign keys, run integrity_check and foreign_key_check after restore/migration. Backup before migration; no destructive reset fallback. Seed role/permission codes and expense categories idempotently, never seed production users with default passwords or sample financial records. Database file in platform app support/private storage; not repository or shared preferences. See SECURITY for restore.
