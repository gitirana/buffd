import 'package:sentry_flutter/sentry_flutter.dart';

const _sensitiveKeyParts = ['password', 'token', 'secret', 'email'];
const _removedHeaders = {'authorization', 'cookie', 'set-cookie'};

SentryEvent scrubEvent(SentryEvent event) {
  final request = event.request;
  if (request != null) event.request = _scrubRequest(request);
  event.user
    ?..ipAddress = null
    ..email = null;
  event
    ..tags = _withoutSensitiveKeys(event.tags)
    ..contexts.removeWhere((key, _) => isSensitiveKey(key));
  for (final breadcrumb in event.breadcrumbs ?? const <Breadcrumb>[]) {
    breadcrumb.data = _withoutSensitiveKeys(breadcrumb.data);
  }
  return event;
}

SentryRequest _scrubRequest(SentryRequest request) => SentryRequest(
  url: request.url,
  method: request.method,
  headers: {
    for (final MapEntry(:key, :value) in request.headers.entries)
      if (!_isRemovedHeader(key)) key: value,
  },
);

bool _isRemovedHeader(String name) =>
    _removedHeaders.contains(name.toLowerCase()) || isSensitiveKey(name);

bool isSensitiveKey(String key) {
  final lower = key.toLowerCase();
  return _sensitiveKeyParts.any(lower.contains);
}

Map<String, V>? _withoutSensitiveKeys<V>(Map<String, V>? values) =>
    values == null
    ? null
    : {
        for (final MapEntry(:key, :value) in values.entries)
          if (!isSensitiveKey(key)) key: value,
      };
