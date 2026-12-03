# Kite migration and repository alignment

## Observed baseline (2026-12-03)
Local project F:/Repo/GymMS, branch main, 51 existing staged edits before this documentation pass. Package gymms, Flutter 3.50.1 / Dart 3.14.0 installed, origin GymMS and upstream ColorlibHQ/Kite. Existing Android/Apple identifiers com.abdurrahmanoori.gymms; retain unless distribution requires change. Root LICENSE is MIT Colorlib; retain notices and verify third-party licenses before distribution.

## Keep and adapt
packages/kite_ui (path dependency, design tokens, tables, chart widgets); ShadApp, responsive shell, navigation, theme, preferences for UI only; Riverpod, GoRouter, existing layout/accessibility tests and native runner setup. Keep pinned SDK and reproducible lockfile. Do not edit generated code manually.

## Replace or retire progressively
lib/core/auth Supabase auth, email/OTP/recovery, demo admin and token storage -> local users/KDF/session/permissions. lib/core/data generic mock/REST/Supabase and authorized adapters -> typed Drift queries and transactional services. lib/features/apps, resources, components, forms, search and dashboard sample workflows -> real GymMS features or preview only. Old languages ar/es/fr/ja -> production English/Dari/Pashto; retain legacy preview localization until isolated or retired. config/production.example.json, supabase/, cloud deep links, tools/auth-e2e and policy tests, web size/font/deployment pipeline -> legacy reference until no remaining dependencies. Do not remove packages still imported; migrate then remove and regenerate lockfiles. Retain upstream docs/assets as reference; docs/gymms is the authoritative product spec.

## Safety and sequence
Separate executable preview from production entrypoint; production must fail closed or show a clearly incomplete setup screen until local auth is ready, never expose template demo admin or mock records. Explicit debug-only preview opt-in; no real business data. Remove preview dependencies only after references and tests have migrated. Native CI should validate formatting, analyzer, tests, Android and Windows release builds; old template web/Supabase CI is not a product requirement. Do not reset/stage/commit/push existing user changes. Track actual migration status in DEVELOPMENT_PLAN; no claim that product is implemented based on docs alone.

## Alignment completed in this pass
- Default lib/main.dart now displays a fail-closed foundation screen; it no longer initializes Supabase or exposes a mock login. Debug-only preview requires GYMMS_TEMPLATE_PREVIEW=true without remote configuration.
- CI now targets native Android/Windows and retains quality and UI-package checks. Original web/Supabase CI jobs are retired from the active workflow, not from the historical Git commits.
- Removed unused direct app_links and flutter_web_plugins dependencies; they remain transitive for retained template components. No blanket dependency upgrade.
- Local database, first-run setup, authentication, production locales, and actual GymMS features remain to be implemented. The preview is not a production application.
