import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymms/main.dart' as gymms;
import 'package:gymms/preview/app.dart';
import 'package:gymms/preview/main.dart' as preview;

void main() {
  testWidgets('default entrypoint does not expose template sign-in', (
    tester,
  ) async {
    await gymms.main();
    await tester.pumpAndSettle();

    expect(find.byType(gymms.GymMSFoundationApp), findsOneWidget);
    expect(find.textContaining('Local database setup'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('explicit debug preview is visibly marked as sample data', (
    tester,
  ) async {
    await preview.main();
    await tester.pumpAndSettle();

    expect(find.byType(KitePreviewApp), findsOneWidget);
    expect(find.textContaining('UI preview only'), findsOneWidget);
    expect(find.byType(gymms.GymMSFoundationApp), findsNothing);
  });
}
