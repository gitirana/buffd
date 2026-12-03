import 'dart:convert';

typedef LineWriter = void Function(String line);

class JsonLogger {
  JsonLogger({required this.write, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final LineWriter write;
  final DateTime Function() _clock;

  void request({
    required String endpoint,
    required Duration duration,
    required int status,
    required String requestId,
  }) {
    _emit(_levelFor(status), 'request', {
      'endpoint': _pathOf(endpoint),
      'durationMs': duration.inMilliseconds,
      'status': status,
      'requestId': requestId,
    });
  }

  void error({required Object error, String? endpoint, String? requestId}) {
    _emit('error', 'error', {
      'error': error.runtimeType.toString(),
      if (endpoint != null) 'endpoint': _pathOf(endpoint),
      'requestId': ?requestId,
    });
  }

  void _emit(String level, String event, Map<String, Object?> fields) {
    write(
      jsonEncode({
        'level': level,
        'time': _clock().toUtc().toIso8601String(),
        'event': event,
        ...fields,
      }),
    );
  }
}

String _levelFor(int status) => switch (status) {
  >= 500 => 'error',
  >= 400 => 'warning',
  _ => 'info',
};

String _pathOf(String endpoint) => endpoint.split('?').first;
