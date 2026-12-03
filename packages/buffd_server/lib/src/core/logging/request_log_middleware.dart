import 'dart:math';

import 'package:buffd_server/src/core/logging/json_logger.dart';
import 'package:serverpod/serverpod.dart';

const _switchingProtocols = 101;
const _internalServerError = 500;

Middleware requestLogMiddleware(
  JsonLogger logger, {
  String Function()? newRequestId,
}) {
  final nextRequestId = newRequestId ?? _randomRequestId;
  return (next) => (request) async {
    final stopwatch = Stopwatch()..start();
    final requestId = nextRequestId();
    final endpoint = request.url.path;
    try {
      final result = await next(request);
      logger.request(
        endpoint: endpoint,
        duration: stopwatch.elapsed,
        status: result is Response ? result.statusCode : _switchingProtocols,
        requestId: requestId,
      );
      return result;
    } catch (error) {
      logger
        ..request(
          endpoint: endpoint,
          duration: stopwatch.elapsed,
          status: _internalServerError,
          requestId: requestId,
        )
        ..error(error: error, endpoint: endpoint, requestId: requestId);
      rethrow;
    }
  };
}

final _random = Random.secure();

String _randomRequestId() => [
  for (var i = 0; i < 8; i++)
    _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
].join();
