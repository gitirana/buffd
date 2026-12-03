import 'package:buffd_server/src/core/rate_limit/rate_limiter.dart';
import 'package:test/test.dart';

void main() {
  late DateTime now;
  late RateLimiter limiter;

  setUp(() {
    now = DateTime.utc(2026, 12, 3, 12);
    limiter = RateLimiter(clock: () => now);
  });

  bool callTimes(int times, String ip) {
    var allowed = true;
    for (var i = 0; i < times; i++) {
      allowed = limiter.allow(ip);
    }
    return allowed;
  }

  test('allows 60 requests in the same window', () {
    expect(callTimes(60, '1.1.1.1'), isTrue);
  });

  test('refuses the 61st request in the same window', () {
    callTimes(60, '1.1.1.1');

    expect(limiter.allow('1.1.1.1'), isFalse);
  });

  test('the next window allows again', () {
    callTimes(61, '1.1.1.1');
    now = now.add(const Duration(minutes: 1));

    expect(limiter.allow('1.1.1.1'), isTrue);
  });

  test('a request late in the window does not extend it', () {
    now = now.add(const Duration(seconds: 59));
    callTimes(61, '1.1.1.1');
    now = now.add(const Duration(seconds: 1));

    expect(limiter.allow('1.1.1.1'), isTrue);
  });

  test('counts each IP separately', () {
    callTimes(61, '1.1.1.1');

    expect(limiter.allow('2.2.2.2'), isTrue);
  });

  test('uses the configured limit', () {
    final strict = RateLimiter(limit: 2, clock: () => now);

    expect(
      [strict.allow('a'), strict.allow('a'), strict.allow('a')],
      [
        true,
        true,
        false,
      ],
    );
  });

  group('client IP', () {
    test('comes from the first X-Forwarded-For value', () {
      expect(
        clientIp(
          forwardedFor: [' 203.0.113.7 , 10.0.0.2', '10.0.0.3'],
          remoteAddress: '10.0.0.1',
        ),
        '203.0.113.7',
      );
    });

    test('falls back to the remote address without the header', () {
      expect(
        clientIp(forwardedFor: null, remoteAddress: '10.0.0.1'),
        '10.0.0.1',
      );
      expect(
        clientIp(forwardedFor: [' '], remoteAddress: '10.0.0.1'),
        '10.0.0.1',
      );
    });
  });

  group('settings', () {
    test('defaults to 60 requests per minute', () {
      expect(rateLimitFromEnvironment(const {}), 60);
    });

    test('reads RATE_LIMIT_PER_MINUTE', () {
      expect(
        rateLimitFromEnvironment(const {'RATE_LIMIT_PER_MINUTE': '120'}),
        120,
      );
    });

    test('ignores an invalid value', () {
      expect(
        rateLimitFromEnvironment(const {'RATE_LIMIT_PER_MINUTE': 'x'}),
        60,
      );
      expect(
        rateLimitFromEnvironment(const {'RATE_LIMIT_PER_MINUTE': '0'}),
        60,
      );
    });
  });
}
