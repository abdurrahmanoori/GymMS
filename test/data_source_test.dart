import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymms/preview/core/auth/auth_repository.dart';
import 'package:gymms/preview/core/data/authorized_data_provider.dart';
import 'package:gymms/preview/core/data/data_provider.dart';
import 'package:gymms/preview/core/data/data_source.dart';
import 'package:gymms/preview/core/data/mock_data_provider.dart';

void main() {
  test('preview provides authorized synthetic data only', () async {
    final repo = DemoAuthRepository(autoSignIn: true);
    addTearDown(repo.dispose);
    final container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    final provider = container.read(dataProvider);
    expect(
      (provider as AuthorizedDataProvider).delegate,
      isA<MockDataProvider>(),
    );
    final result = await provider.getList('orders', const ListParams());
    expect(result.rows, isNotEmpty);
    expect(result.total, greaterThan(result.rows.length));
  });
}
