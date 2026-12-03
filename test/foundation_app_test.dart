import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymms/main.dart' as gymms;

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
}
