@Tags(['integration'])
@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';

import 'package:buffd_server/server.dart';
import 'package:buffd_server/src/core/logging/json_logger.dart';
import 'package:buffd_server/src/core/rate_limit/rate_limiter.dart';
import 'package:buffd_server/src/generated/serverpod.dart';
import 'package:test/test.dart';

const _limit = 5;

class _UnexpectedFailure implements Exception {
  const _UnexpectedFailure();

  @override
  String toString() => 'UnexpectedFailure: password=hunter2';
}

void main() {
  late Serverpod pod;
  late HttpClient client;
  late List<String> logLines;

  setUpAll(() async {
    logLines = [];
    pod = buildServerpod(
      ['--mode', 'test', '--apply-migrations'],
      logger: JsonLogger(write: logLines.add),
      rateLimiter: RateLimiter(limit: _limit),
      configOverride: (config) => config.copyWith(runMode: 'staging'),
    );
    pod.server.addMiddleware(
      (next) =>
          (request) => request.url.path == '/boom'
          ? throw const _UnexpectedFailure()
          : next(request),
    );
    await pod.start(runInGuardedZone: false);
    client = HttpClient();
  });

  tearDownAll(() async {
    client.close(force: true);
    await pod.shutdown(exitProcess: false);
  });

  Future<(int, String)> post(
    String path, {
    String forwardedFor = '198.51.100.1',
  }) async {
    final request = await client.post('localhost', pod.server.port, path);
    request.headers
      ..contentType = ContentType.json
      ..set('X-Forwarded-For', forwardedFor);
    request.write('{}');
    final response = await request.close();
    return (response.statusCode, await utf8.decodeStream(response));
  }

  test('runs in staging mode', () {
    expect(pod.runMode, 'staging');
  });

  test('an unexpected error returns a generic 500 without the stack', () async {
    final (status, body) = await post('/boom', forwardedFor: '198.51.100.2');

    expect(status, HttpStatus.internalServerError);
    expect(body, isNot(contains('hunter2')));
    expect(body, isNot(contains('UnexpectedFailure')));
    expect(body, isNot(contains('.dart')));
    expect(logLines.join('\n'), isNot(contains('hunter2')));
  });

  test('the health check answers through the API route', () async {
    final (status, body) = await post(
      '/health/check',
      forwardedFor: '198.51.100.3',
    );

    expect(status, HttpStatus.ok);
    expect(body, contains('"apiVersion":1'));
  });

  test('refuses with 429 above the limit for the same client IP', () async {
    final statuses = [
      for (var i = 0; i <= _limit; i++)
        (await post('/health/check', forwardedFor: '198.51.100.4')).$1,
    ];

    expect(statuses.take(_limit), everyElement(HttpStatus.ok));
    expect(statuses.last, HttpStatus.tooManyRequests);
    expect(
      (await post('/health/check', forwardedFor: '198.51.100.5')).$1,
      HttpStatus.ok,
    );
  });
}
