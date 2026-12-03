import 'dart:convert';
import 'dart:io';

import 'package:buffd_server/src/core/logging/json_logger.dart';
import 'package:buffd_server/src/core/logging/request_log_middleware.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  late List<Map<String, Object?>> entries;
  late RelicServer server;
  late HttpClient client;

  setUp(() async {
    entries = [];
    final logger = JsonLogger(
      write: (line) => entries.add(jsonDecode(line) as Map<String, Object?>),
    );
    final app = RelicApp()
      ..use('/', requestLogMiddleware(logger, newRequestId: () => 'req-1'))
      ..post('/health', (request) => Response.ok())
      ..post('/broken', (request) => throw StateError('password=hunter2'));
    server = await app.serve(port: 0);
    client = HttpClient();
  });

  tearDown(() async {
    client.close(force: true);
    await server.close(force: true);
  });

  Future<int> post(String path) async {
    final request = await client.post('localhost', server.port, path);
    request.headers.set('Authorization', 'Bearer secret-abc');
    request.write('{"email":"a@b.com"}');
    final response = await request.close();
    await response.drain<void>();
    return response.statusCode;
  }

  test('logs the endpoint, status, duration and request id', () async {
    await post('/health?token=abc');

    final entry = entries.single;
    expect(entry['event'], 'request');
    expect(entry['endpoint'], '/health');
    expect(entry['status'], 200);
    expect(entry['requestId'], 'req-1');
    expect(entry['durationMs'], isA<int>());
  });

  test('logs a failed request and its error without sensitive data', () async {
    final status = await post('/broken');

    expect(status, 500);
    expect(entries.map((entry) => entry['event']), ['request', 'error']);
    expect(entries.first['status'], 500);
    expect(entries.last['error'], 'StateError');
    final written = jsonEncode(entries);
    for (final secret in ['hunter2', 'secret-abc', 'a@b.com']) {
      expect(written, isNot(contains(secret)));
    }
  });
}
