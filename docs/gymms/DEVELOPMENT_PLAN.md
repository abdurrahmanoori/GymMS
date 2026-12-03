# Development roadmap

This is a dependency-ordered plan, not a second progress tracker. Use [GymMS Development Roadmap](https://github.com/users/abdurrahmanoori/projects/14) and [GitHub Issues](https://github.com/abdurrahmanoori/GymMS/issues) for live status. Follow [GITHUB_WORKFLOW.md](GITHUB_WORKFLOW.md) for updates and completion evidence.

- P0 foundation ([#5](https://github.com/abdurrahmanoori/GymMS/issues/5), [#6](https://github.com/abdurrahmanoori/GymMS/issues/6)): isolate Kite preview, confirm SDK/CI, set up local Drift DB, test migrations and bootstrap; localization framework and navigation.
- P0 security/config ([#7](https://github.com/abdurrahmanoori/GymMS/issues/7)): first-run gym and Admin, local authentication, permissions and audit foundation; local storage paths.
- P0 courts/schedules ([#8](https://github.com/abdurrahmanoori/GymMS/issues/8), [#9](https://github.com/abdurrahmanoori/GymMS/issues/9)): court CRUD, effective-dated slot generation, closure validation and historical snapshots.
- P0 pricing ([#10](https://github.com/abdurrahmanoori/GymMS/issues/10)): tariffs, bulk editor, deterministic resolution and tests.
- P0 customers ([#11](https://github.com/abdurrahmanoori/GymMS/issues/11)): customer/contact management and search.
- P0 bookings/finance vertical slice ([#12](https://github.com/abdurrahmanoori/GymMS/issues/12), [#13](https://github.com/abdurrahmanoori/GymMS/issues/13)): availability, one-time booking, invoice and optional deposit in one transaction; lifecycle and debt.
- P0 finance completion ([#13](https://github.com/abdurrahmanoori/GymMS/issues/13)): allocation, credit, refunds, adjustments, statements and correction tests.
- P0 contracts ([#14](https://github.com/abdurrahmanoori/GymMS/issues/14)): date/count generation, conflict preview, negotiated amount, session consumption, termination and renewal.
- P0 expenses/reports ([#15](https://github.com/abdurrahmanoori/GymMS/issues/15)): categories, cash flow, receivables and utilization.
- P0 backup/restore ([#16](https://github.com/abdurrahmanoori/GymMS/issues/16)): consistent snapshots, recovery, pre-migration backups and validation; test from earliest DB release.
- P0 localization completeness and accessibility ([#17](https://github.com/abdurrahmanoori/GymMS/issues/17)): English, Dari, Pashto, Gregorian/Solar Hijri; desktop and Android.
- P0 release ([#18](https://github.com/abdurrahmanoori/GymMS/issues/18)): no network required, native builds, integration tests, release checklist, clean data, license notices.
- Later ([#19](https://github.com/abdurrahmanoori/GymMS/issues/19)): printed receipts, PDF/Excel exports, signed offline licensing, optional enhancements; no sync until separately approved.

## Release gate
Format, analyzer (warnings/errors fatal; inherited infos temporarily tolerated), all tests, Android APK and Windows build with suitable toolchains. Test fresh setup, restart, offline operation, upgrade, restore and multi-user permission denial on real target devices. Verify no demo records/routes/default credentials are accessible in production. Report actual command results and blockers; no claim of successful build unless observed. Preserve existing staged work, do not commit/push unless asked.
