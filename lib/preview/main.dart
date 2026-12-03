import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../main.dart' as product;
import 'app.dart';

/// Visual development only. This entrypoint never opens a production database
/// or loads persisted product preferences.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kDebugMode) {
    await product.main();
    return;
  }
  runApp(const ProviderScope(child: KitePreviewApp()));
}
