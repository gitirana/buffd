import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:games_app_flutter/core/network/api_client_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('points to the local server when API_URL is not defined', () {
    expect(apiUrl, 'http://localhost:8080/');
  });

  test('creates one client for the whole app', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final first = container.read(apiClientProvider);
    final second = container.read(apiClientProvider);

    expect(first.host, apiUrl);
    expect(identical(first, second), isTrue);
  });
}
