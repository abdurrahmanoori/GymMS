# Application architecture

## Target
Flutter/Dart native Android and Windows, one standalone SQLite database per gym. No API, Supabase, PowerSync, cloud auth or runtime internet. Keep existing packages/kite_ui path dependency and ShadApp design system; do not introduce a competing UI stack. Riverpod for dependency injection/state, GoRouter for navigation, Drift for typed queries and migrations, intl and Flutter localization. Select compatible versions against the pinned SDK, commit lockfile; evaluate shamsi_date, path_provider, file_picker and a vetted password KDF implementation when needed. No unused direct dependencies. Use shared_preferences only for noncritical UI preferences.

## Structure
- lib/main.dart: local bootstrap, database lifecycle, first-run setup and ProviderScope.
- lib/app.dart: planned product shell, router, theme, localization; reuse existing components selectively.
- lib/core/database/: Drift tables, connection, schema migrations, DAO coordination.
- lib/core/auth/, core/security/: local authentication, permission checks, current actor.
- lib/core/router/, core/theme/, core/l10n/, lib/l10n/: planned product infrastructure, adapted from preview where appropriate.
- lib/features/{courts,time_slots,pricing,customers,bookings,contracts,finance,expenses,reports,users,backup,settings,dashboard}/.
- Complex features: domain (types/invariants), application (services/use cases), data (typed DAO/repository), presentation (pages/widgets/providers). Small features need only meaningful layers.
- lib/shared/: planned reusable product layout, input and empty/error states. packages/kite_ui/: shared visual controls, never business rules.
- lib/preview/: isolated legacy UI reference with a debug-only entrypoint, synthetic data and independent in-memory settings. Production must not import this namespace. Port useful code into the product namespace as features are implemented; never import demo business logic.
- test/: pure domain and real in-memory SQLite tests, widget tests; integration_test/: native workflows.

## Dependency direction
Presentation -> application -> domain and persistence abstractions; data implements persistence and uses Drift; domain remains independent of Flutter widgets and SQLite. Riverpod injects clock/database/auth/services. Cross-feature transactions share database instance; booking + invoice + payment + audit are atomic. Avoid generic untyped CRUD for financial/booking aggregates. No mandatory CQRS, MediatR-style handlers, generic repository, microservices or layers that add no value.

## Services
AvailabilityService (slots/closure/conflict); PricingService (date-based resolution); BookingService (lifecycle and transactional writes); RecurrenceGenerator (pure deterministic generation); ContractService (preview/activation/renewal); InvoiceService, PaymentService, ExpenseService (financial invariants); PermissionService (deny by default); BackupService (consistent snapshot, safe restore). Feature queries are typed and paginated when required. Reactive database queries refresh calendar and balances on committed writes.

## Bootstrap and failure
Production starts offline, opens database, migrates, runs initial admin setup if empty, then local login; never default to demo admin if startup fails. Show actionable safe errors, retry without corrupting data. Close resources appropriately. Do not expose PII or credentials in logs. Use injected clock, local date value types, UTC audit instants. Keep native app IDs already configured unless intentionally changing distribution identity. Existing Kite implementation is transitional; see TEMPLATE_MIGRATION.
