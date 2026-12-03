import 'dart:convert';

import 'package:buffd_server/src/core/logging/json_logger.dart';
import 'package:test/test.dart';

void main() {
  late List<String> lines;
  late JsonLogger logger;

  setUp(() {
    lines = [];
    logger = JsonLogger(
      write: lines.add,
      clock: () => DateTime.utc(2026, 12, 3, 12, 30, 5, 120),
    );
  });

  Map<String, Object?> onlyEntry() =>
      jsonDecode(lines.single) as Map<String, Object?>;

  group('request', () {
    test('writes one JSON line with the request fields', () {
      logger.request(
        endpoint: '/health',
        duration: const Duration(milliseconds: 42),
        status: 200,
        requestId: 'a1b2c3',
      );

      expect(onlyEntry(), {
        'level': 'info',
        'time': '2026-12-03T12:30:05.120Z',
        'event': 'request',
        'endpoint': '/health',
        'durationMs': 42,
        'status': 200,
        'requestId': 'a1b2c3',
      });
    });

    test('uses warning for client errors and error for server errors', () {
      logger
        ..request(
          endpoint: '/health',
          duration: Duration.zero,
          status: 429,
          requestId: 'a',
        )
        ..request(
          endpoint: '/health',
          duration: Duration.zero,
          status: 500,
          requestId: 'b',
        );

      final levels = [
        for (final line in lines) (jsonDecode(line) as Map)['level'],
      ];
      expect(levels, ['warning', 'error']);
    });

    test('drops the query string of the endpoint', () {
      logger.request(
        endpoint: '/health?token=abc',
        duration: Duration.zero,
        status: 200,
        requestId: 'a',
      );

      expect(onlyEntry()['endpoint'], '/health');
      expect(lines.single, isNot(contains('token')));
    });
  });

  group('error', () {
    test('writes the error type without its message', () {
      logger.error(
        error: StateError('password=hunter2 for a@b.com'),
        endpoint: '/health',
        requestId: 'a1b2c3',
      );

      expect(onlyEntry(), {
        'level': 'error',
        'time': '2026-12-03T12:30:05.120Z',
        'event': 'error',
        'error': 'StateError',
        'endpoint': '/health',
        'requestId': 'a1b2c3',
      });
      expect(lines.single, isNot(contains('hunter2')));
      expect(lines.single, isNot(contains('a@b.com')));
    });

    test('omits the endpoint and the request id when unknown', () {
      logger.error(error: const FormatException('x'));

      expect(onlyEntry().keys, ['level', 'time', 'event', 'error']);
    });
  });
}
