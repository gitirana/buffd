import 'package:buffd_server/src/core/rate_limit/rate_limiter.dart';
import 'package:serverpod/serverpod.dart';

const _tooManyRequests = 429;

Middleware rateLimitMiddleware(RateLimiter limiter) =>
    (next) => (request) {
      final ip = clientIp(
        forwardedFor: request.headers['x-forwarded-for'],
        remoteAddress: request.connectionInfo.remote.address.toString(),
      );
      if (!limiter.allow(ip)) return Response(_tooManyRequests);
      return next(request);
    };
