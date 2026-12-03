# GymMS agent instructions

## Source of truth
GymMS is a fully offline, single-device futsal court management product for Android and Windows, derived from Kite. Read [docs/gymms/README.md](docs/gymms/README.md) before changing code, then the relevant specification. Confirmed requirements in REQUIREMENTS and BUSINESS_RULES are binding; DECISIONS distinguishes approved rules, engineering defaults and unresolved policies. Do not treat inherited Kite docs, mock records, role policies or REST/Supabase code as GymMS requirements. Update the owning Markdown file when business or technical decisions change.

## Architecture
Flutter/Dart, existing kite_ui design package, Riverpod, GoRouter, SQLite/Drift target. Feature-first organization; typed domain/application services and DAOs. UI never owns financial or booking rules. No backend, network auth, sync or server dependencies in production. Shared preferences only for UI settings. Direct shadcn_ui imports stay inside packages/kite_ui. Use existing native branding and SDK pin. Keep original MIT license and notices.

## Non-negotiable invariants
- Every session exactly 90 minutes, no overnight, no overlapping occupied intervals on same court/date even across slot revisions.
- Pricing by court, weekday, slot and validity; preserve historical charges. Money integer AFN minor units, never double.
- Recurring contracts generate real bookings atomically; no-show consumes a session; no direct transfer. Contract child sessions never invoice independently.
- Booking, invoice, payment and audit writes atomic; no hard delete of posted financial history. Authorization in application services, not just UI.
- Local admin setup and password hashing required before real use; no production demo access or default credentials.
- Store Gregorian local business dates separately from UTC instants; UI English/Dari/Pashto and Gregorian/Solar Hijri.
- Preserve data through migrations and validated consistent backup/restore.

## Development workflow
Read [development plan](docs/gymms/DEVELOPMENT_PLAN.md), [coding standards](docs/gymms/CODING_STANDARDS.md) and [tests](docs/gymms/TEST_CASES.md). Inspect current status and existing edits first. Implement small vertical slices, add tests for changed invariants, keep docs synchronized. Never reset or overwrite unrelated user work, commit or push without request. No blanket dependency upgrades. No fake implementation or test claims.

## Mandatory GitHub tracking
Read [GITHUB_WORKFLOW.md](docs/gymms/GITHUB_WORKFLOW.md) before any meaningful implementation task. GitHub Issues and [Project #14](https://github.com/users/abdurrahmanoori/projects/14) are the authoritative implementation tracker, not Markdown checkboxes. Search/reuse or create the matching issue, add it to the project if missing, and mark In Progress when starting. Update the issue with actual implementation and test evidence; use In Review for locally verified but undelivered work. Once verified on main, close as completed, set Done, and verify both remotely. Check parent acceptance criteria before closing an epic. Routine tracker updates for GymMS are authorized; no commit/push/merge without explicit request. Use the GitHub connector for issue operations and authenticated gh CLI for Project status and sub-issue relationships. If access fails, report exactly what needs updating. Never silently skip tracking or mark unverified work complete.

## Commands
Flutter 3.50.1 / Dart 3.14.0, as pinned in .fvmrc and CI.
- flutter pub get
- dart format lib test
- flutter analyze --no-fatal-infos (temporary inherited info allowance; errors/warnings still fail)
- flutter test
- flutter gen-l10n (after ARB changes)
- flutter run -d windows
- flutter run -d <android-device-id>
- flutter build windows --release / flutter build apk --release

The legacy Kite preview is available only in debug mode via `flutter run -d windows -t lib/preview/main.dart`. Production code must not import `lib/preview/`. Run `python tools/check-production-boundary.py` when changing entrypoints, dependencies or native manifests. Do not use the preview with real data. See TEMPLATE_MIGRATION for the migration boundary and remaining work.
