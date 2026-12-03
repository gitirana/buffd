const defaultRequestsPerMinute = 60;

class RateLimiter {
  RateLimiter({
    this.limit = defaultRequestsPerMinute,
    this.window = const Duration(minutes: 1),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final int limit;
  final Duration window;
  final DateTime Function() _clock;
  final _counts = <String, int>{};
  int? _currentWindow;

  bool allow(String clientIp) {
    _resetOnNewWindow();
    final count = (_counts[clientIp] ?? 0) + 1;
    _counts[clientIp] = count;
    return count <= limit;
  }

  void _resetOnNewWindow() {
    final windowIndex =
        _clock().microsecondsSinceEpoch ~/ window.inMicroseconds;
    if (windowIndex == _currentWindow) return;
    _currentWindow = windowIndex;
    _counts.clear();
  }
}

String clientIp({
  required Iterable<String>? forwardedFor,
  required String remoteAddress,
}) {
  final first = forwardedFor
      ?.expand((value) => value.split(','))
      .map((value) => value.trim())
      .firstOrNull;
  return first == null || first.isEmpty ? remoteAddress : first;
}

int rateLimitFromEnvironment(Map<String, String> environment) {
  final value = int.tryParse(environment['RATE_LIMIT_PER_MINUTE'] ?? '');
  return value == null || value < 1 ? defaultRequestsPerMinute : value;
}
