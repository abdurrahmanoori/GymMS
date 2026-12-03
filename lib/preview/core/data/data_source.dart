import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/session.dart';
import 'authorized_data_provider.dart';
import 'data_provider.dart';
import 'mock_data_provider.dart';

/// Preview-only synthetic records. No remote backend or database is supported.
final dataProvider = Provider<DataProvider>((ref) {
  ref.watch(sessionProvider.select((user) => (user?.id, user?.role)));
  return AuthorizedDataProvider(
    MockDataProvider(),
    currentUser: () => ref.read(sessionProvider),
  );
});
