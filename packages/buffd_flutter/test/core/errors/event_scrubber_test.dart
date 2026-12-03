import 'package:buffd_flutter/core/errors/event_scrubber.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

SentryEvent _eventWithEverything() => SentryEvent(
  message: SentryMessage('boom'),
  request: SentryRequest(
    url: 'https://api.buffd.dev/health',
    method: 'POST',
    queryString: 'token=abc',
    cookies: 'session=abc',
    data: {'password': '123'},
    headers: {
      'Authorization': 'Bearer abc',
      'Cookie': 'session=abc',
      'X-Api-Token': 'abc',
      'Content-Type': 'application/json',
    },
  ),
  user: SentryUser(id: '42', ipAddress: '10.0.0.1', email: 'a@b.com'),
  tags: {'feature': 'health', 'userEmail': 'a@b.com'},
  contexts: Contexts()
    ..['attempt'] = {'count': 2}
    ..['clientSecret'] = {'value': 'abc'}
    ..['PASSWORD_hash'] = {'value': 'abc'}
    ..['refresh_token'] = {'value': 'abc'},
  breadcrumbs: [
    Breadcrumb(
      message: 'call',
      data: {'endpoint': 'health', 'accessToken': 'abc'},
    ),
  ],
);

void main() {
  late SentryEvent scrubbed;

  setUp(() => scrubbed = scrubEvent(_eventWithEverything()));

  test('removes the Authorization and Cookie headers', () {
    expect(scrubbed.request!.headers.keys, ['Content-Type']);
  });

  test('removes the request body, cookies and query string', () {
    expect(scrubbed.request!.data, isNull);
    expect(scrubbed.request!.cookies, isNull);
    expect(scrubbed.request!.queryString, isNull);
  });

  test('keeps the url without the query and the method', () {
    expect(scrubbed.request!.url, 'https://api.buffd.dev/health');
    expect(scrubbed.request!.method, 'POST');
  });

  test('removes the IP address and the e-mail of the user', () {
    expect(scrubbed.user!.ipAddress, isNull);
    expect(scrubbed.user!.email, isNull);
    expect(scrubbed.user!.id, '42');
  });

  test('removes keys with password, token, secret or email', () {
    expect(scrubbed.tags, {'feature': 'health'});
    expect(scrubbed.contexts['attempt'], {'count': 2});
    expect(
      scrubbed.contexts.keys,
      isNot(anyOf(contains('clientSecret'), contains('PASSWORD_hash'))),
    );
    expect(scrubbed.contexts.keys, isNot(contains('refresh_token')));
    expect(scrubbed.breadcrumbs!.single.data, {'endpoint': 'health'});
  });

  test('keeps the message of the error', () {
    expect(scrubbed.message!.formatted, 'boom');
  });

  test('accepts an event without request, user or contexts', () {
    final event = scrubEvent(SentryEvent(message: SentryMessage('boom')));

    expect(event.request, isNull);
    expect(event.user, isNull);
    expect(event.message!.formatted, 'boom');
  });
}
