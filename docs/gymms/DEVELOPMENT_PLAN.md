# Development roadmap

This is a dependency-ordered plan, not a claim of completed implementation. Update checkboxes only with code and verification evidence.

- [ ] P0 foundation: isolate Kite preview, confirm SDK/CI, set up local Drift DB, test migrations and bootstrap; localization framework and navigation.
- [ ] P0 security/config: first-run gym and Admin, local authentication, permissions and audit foundation; local storage paths.
- [ ] P0 courts/schedules: court CRUD, effective-dated slot generation, closure validation and historical snapshots.
- [ ] P0 pricing: tariffs, bulk editor, deterministic resolution and tests.
- [ ] P0 customers: customer/contact management and search.
- [ ] P0 bookings/finance vertical slice: availability, one-time booking, invoice and optional deposit in one transaction; lifecycle and debt.
- [ ] P0 finance completion: allocation, credit, refunds, adjustments, statements and correction tests.
- [ ] P0 contracts: date/count generation, conflict preview, negotiated amount, session consumption, termination and renewal.
- [ ] P0 expenses/reports: categories, cash flow, receivables and utilization.
- [ ] P0 backup/restore: consistent snapshots, recovery, pre-migration backups and validation; test from earliest DB release.
- [ ] P0 localization completeness and accessibility: English, Dari, Pashto, Gregorian/Solar Hijri; desktop and Android.
- [ ] P0 release: no network required, native builds, integration tests, release checklist, clean data, license notices.
- [ ] Later: printed receipts, PDF/Excel exports, signed offline licensing, optional enhancements; no sync until separately approved.

## Release gate
Format, analyzer (warnings/errors fatal; inherited infos temporarily tolerated), all tests, Android APK and Windows build with suitable toolchains. Test fresh setup, restart, offline operation, upgrade, restore and multi-user permission denial on real target devices. Verify no demo records/routes/default credentials are accessible in production. Report actual command results and blockers; no claim of successful build unless observed. Preserve existing staged work, do not commit/push unless asked.
