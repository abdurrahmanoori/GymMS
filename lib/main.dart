import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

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
