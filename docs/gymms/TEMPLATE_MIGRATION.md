# Kite migration and repository alignment

## Observed baseline (2026-12-03)
Local project F:/Repo/GymMS, branch main, 51 existing staged edits before this documentation pass. Package gymms, Flutter 3.50.1 / Dart 3.14.0 installed, origin GymMS and upstream ColorlibHQ/Kite. Existing Android/Apple identifiers com.abdurrahmanoori.gymms; retain unless distribution requires change. Root LICENSE is MIT Colorlib; retain notices and verify third-party licenses before distribution.

## Keep and adapt
packages/kite_ui (path dependency, design tokens, tables, chart widgets); ShadApp, responsive shell, navigation, theme, preferences for UI only; Riverpod, GoRouter, existing layout/accessibility tests and native runner setup. Keep pinned SDK and reproducible lockfile. Do not edit generated code manually.

## Migration boundary (issue #5)
All inherited application source, mock authentication/data, demo screens and locale catalogs live under lib/preview/. The default lib/main.dart has no import of preview code. Run the visual reference with `flutter run -d windows -t lib/preview/main.dart`; its entrypoint falls back to the product in non-debug modes. Preview state is synthetic and in-memory, not loaded from product storage. The old GYMMS_TEMPLATE_PREVIEW flag is retired. Use packages/kite_ui directly in new product code and port suitable layouts/components selectively.

Removed obsolete Supabase authentication, session-storage and REST/Supabase data adapters, direct cloud dependencies, cloud deployment configuration and cloud-only tests/tools. Their history remains in Git. Native cloud callback registration and Android main INTERNET permission were removed; debug/profile manifests retain Flutter development tooling permission. Optional preview link examples remain debug-only. Existing upstream docs are historical reference, not valid product setup instructions.

The real local authentication, Drift persistence, product localization, and domain screens remain separate roadmap issues (#6–#17). Do not add placeholder implementations merely to complete template migration. Existing preview tests remain relevant to UI reuse, not proof of real business functionality.

## Safety and sequence
Separate executable preview from production entrypoint; production must fail closed or show a clearly incomplete setup screen until local auth is ready, never expose template demo admin or mock records. Explicit debug-only preview opt-in; no real business data. Remove preview dependencies only after references and tests have migrated. Native CI should validate formatting, analyzer, tests, Android and Windows release builds; old template web/Supabase CI is not a product requirement. Do not reset/stage/commit/push existing user changes. Track actual migration status in [GitHub issue #5](https://github.com/abdurrahmanoori/GymMS/issues/5); no claim that product is implemented based on docs alone.

## Initial alignment (previous pass)
- Default lib/main.dart displays a fail-closed foundation screen; it no longer initializes Supabase or exposes a mock login.
- CI now targets native Android/Windows and retains quality and UI-package checks. Original web/Supabase CI jobs are retired from the active workflow, not from the historical Git commits.
- Removed unused direct app_links and flutter_web_plugins dependencies; they remain transitive for retained template components. No blanket dependency upgrade.
- Local database, first-run setup, authentication, production locales, and actual GymMS features remain to be implemented. The preview is not a production application.

## Regression checks
Run `python tools/check-production-boundary.py`, `python tools/check-l10n.py`, `flutter analyze --no-fatal-infos`, and `flutter test`. The CI boundary check rejects product imports of the preview, direct retired cloud dependencies and the legacy Android network permission/callback. The generated localization files still belong to the preview until production localization is implemented. Native release builds and offline smoke tests remain release gates.
