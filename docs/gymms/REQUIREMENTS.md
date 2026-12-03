# Functional and non-functional requirements

## Product
GymMS (Gymnasium Management System) manages futsal courts, not fitness memberships or exercise tracking. Primary users are gym owners, administrators and reception operators. One independent gym per installation; sell the same application to multiple independent gyms. Each gym uses one Android device OR one Windows computer; no shared multi-device database, internet dependency, server, cloud authentication, REST API or sync in v1. Data survives restart.

## Confirmed requirements
| ID | Requirement |
|---|---|
| FR-01 | Configure gym profile and one or more courts, each with its own name, capacity (e.g. 5 or 7 players per team), operating schedule and price. |
| FR-02 | Fixed 90-minute independent time slots; no overlapping slots or play beyond midnight. Configurable operating hours. |
| FR-03 | Prices differ by court, slot and weekday (including Friday); changes must preserve historical charges. |
| FR-04 | Display daily court availability and customer bookings; support telephone/walk-in reservations. |
| FR-05 | One-time reservations; no transfer to another date. Optional deposit; allow deferred and partial payment. |
| FR-06 | Recurring weekly reservations with one or more days, courts and slots, for a calendar date range or a fixed number of sessions. Contracts may exceed one month. |
| FR-07 | A recurring customer no-show consumes the reserved session. One-time no-show fees depend on circumstances. |
| FR-08 | Discounts for recurring customers; display customer statements, outstanding debt and payment history. |
| FR-09 | Record expenses (electricity, rent, salaries, maintenance and other categories). |
| FR-10 | Local Admin and additional operators with different permissions. |
| FR-11 | English, Dari and Pashto, RTL/LTR; Gregorian and Afghan Solar Hijri calendars. |
| FR-12 | Local backup and restore; operational and financial reports. |
| FR-13 | Printed invoices/receipts deferred to later release. |
| FR-14 | Commercial distribution to independent gyms. |

## Operational features
Gym settings, court and slot management, pricing, customers/team contacts, daily/weekly booking calendar, one-time bookings, recurring contracts, invoices and payments, expenses, reports, users/roles, audit, backup/restore. Search by customer name, team or phone. Show historical records even after a court/customer is deactivated. Gym name, contact, logo and address configurable.

## Quality requirements
Atomic transactions and database-level integrity; durable data; actionable errors; responsive desktop/mobile; fully offline runtime including fonts and authentication; role checks in application services; migration and recovery tests; local date and currency correctness. No real customer data in demos/tests. No hosted account required. Development dependency downloads are not a runtime requirement.

## Scope exclusions
Cloud, public customer self-service, online payments, multi-device sync, multi-tenant server, full accrual accounting, gym fitness memberships, inventory, receipt printing and offline licensing enforcement are outside initial release. PDF/Excel export and signed licensing may follow. See [DECISIONS](DECISIONS.md) for proposed defaults.
