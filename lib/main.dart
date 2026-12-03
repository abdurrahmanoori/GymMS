import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/preferences/preferences_store.dart';

const _templatePreview = bool.fromEnvironment('GYMMS_TEMPLATE_PREVIEW');
const _remoteConfigured =
    String.fromEnvironment('KITE_API_URL') != '' ||
    String.fromEnvironment('SUPABASE_URL') != '' ||
    String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY') != '' ||
    String.fromEnvironment('SUPABASE_ANON_KEY') != '' ||
    String.fromEnvironment('KITE_AUTH_REDIRECT_URL') != '';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Keep the inherited mock application isolated from the product entrypoint.
  // Release builds must not grant demo administrator access.
  if (kDebugMode && _templatePreview && !_remoteConfigured) {
    final preferences = await PreferencesStore.load();
    runApp(
      ProviderScope(
        overrides: [preferencesStoreProvider.overrideWithValue(preferences)],
        child: const GymMSApp(),
      ),
    );
    return;
  }

  runApp(const GymMSFoundationApp());
}

/// Temporary fail-closed entrypoint until local database and identity exist.
class GymMSFoundationApp extends StatelessWidget {
  const GymMSFoundationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'GymMS',
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'GymMS is under development. Local database setup and '
              'authentication are not available yet.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
