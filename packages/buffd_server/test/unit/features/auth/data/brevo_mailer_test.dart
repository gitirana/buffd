import 'dart:convert';

import 'package:buffd_server/src/features/auth/data/brevo_mailer.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

void main() {
  final appUrl = Uri.parse('https://buffd.test/app');
  late List<http.Request> requests;
  late List<String> logs;

  BrevoMailer mailerWith({String? apiKey, int status = 201}) {
    requests = [];
    logs = [];
    return BrevoMailer(
      settings: apiKey == null
          ? null
          : BrevoSettings(apiKey: apiKey, senderEmail: 'oi@buffd.test'),
      appUrl: appUrl,
      client: MockClient((request) async {
        requests.add(request);
        return http.Response('{}', status);
      }),
      log: logs.add,
    );
  }

  Map<String, dynamic> bodyOf(http.Request request) =>
      jsonDecode(request.body) as Map<String, dynamic>;

  group('with a Brevo key', () {
    test('sends the registration code through the Brevo API', () async {
      final mailer = mailerWith(apiKey: 'brevo-key');

      await mailer.sendRegistrationCode(
        email: 'ana@buffd.test',
        code: '123456',
      );

      expect(requests, hasLength(1));
      final request = requests.single;
      expect(request.method, 'POST');
      expect(request.url, Uri.parse('https://api.brevo.com/v3/smtp/email'));
      expect(request.headers['api-key'], 'brevo-key');
      expect(request.headers['content-type'], startsWith('application/json'));
      final body = bodyOf(request);
      expect(body['sender'], {'email': 'oi@buffd.test', 'name': 'Buffd'});
      expect(body['to'], [
        {'email': 'ana@buffd.test'},
      ]);
      expect(body['subject'], isNotEmpty);
      expect(body['textContent'], contains('123456'));
      expect(body['textContent'], contains('15 minutos'));
      expect(logs, isEmpty);
    });

    test('sends the password reset code with the new password link', () async {
      final mailer = mailerWith(apiKey: 'brevo-key');

      await mailer.sendPasswordResetCode(
        email: 'ana@buffd.test',
        requestId: 'request-1',
        code: '654321',
      );

      final text = bodyOf(requests.single)['textContent'] as String;
      expect(text, contains('654321'));
      expect(text, contains('15 minutos'));
      expect(
        text,
        contains(
          'https://buffd.test/app/nova-senha?request=request-1&code=654321',
        ),
      );
    });

    test('fails when Brevo refuses the message', () async {
      final mailer = mailerWith(apiKey: 'brevo-key', status: 401);

      expect(
        mailer.sendRegistrationCode(email: 'ana@buffd.test', code: '123456'),
        throwsA(isA<BrevoDeliveryException>()),
      );
    });
  });

  group('without a Brevo key', () {
    test('logs the registration code instead of sending it', () async {
      final mailer = mailerWith();

      await mailer.sendRegistrationCode(
        email: 'ana@buffd.test',
        code: '123456',
      );

      expect(requests, isEmpty);
      expect(logs.single, contains('ana@buffd.test'));
      expect(logs.single, contains('123456'));
    });

    test('logs the password reset link instead of sending it', () async {
      final mailer = mailerWith();

      await mailer.sendPasswordResetCode(
        email: 'ana@buffd.test',
        requestId: 'request-1',
        code: '654321',
      );

      expect(requests, isEmpty);
      expect(
        logs.single,
        contains(
          'https://buffd.test/app/nova-senha?request=request-1&code=654321',
        ),
      );
    });
  });

  group('settings from passwords', () {
    test('are missing without the Brevo key', () {
      expect(
        BrevoSettings.fromPasswords({'brevoSenderEmail': 'oi@buffd.test'}.get),
        isNull,
      );
    });

    test('are missing with an empty Brevo key', () {
      expect(
        BrevoSettings.fromPasswords(
          {'brevoApiKey': '', 'brevoSenderEmail': 'oi@buffd.test'}.get,
        ),
        isNull,
      );
    });

    test('read the key and the sender', () {
      final settings = BrevoSettings.fromPasswords(
        {'brevoApiKey': 'brevo-key', 'brevoSenderEmail': 'oi@buffd.test'}.get,
      );

      expect(settings?.apiKey, 'brevo-key');
      expect(settings?.senderEmail, 'oi@buffd.test');
    });
  });
}

extension on Map<String, String> {
  String? get(String key) => this[key];
}
