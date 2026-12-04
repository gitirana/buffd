import 'dart:convert';

import 'package:buffd_server/src/features/auth/domain/enabled_login_methods.dart';
import 'package:buffd_server/src/features/auth/domain/session_policy.dart';
import 'package:http/http.dart' as http;

class BrevoSettings {
  const BrevoSettings({required this.apiKey, required this.senderEmail});

  final String apiKey;
  final String senderEmail;

  static BrevoSettings? fromPasswords(PasswordReader password) {
    final apiKey = password('brevoApiKey');
    final senderEmail = password('brevoSenderEmail');
    if (apiKey == null || apiKey.isEmpty) return null;
    if (senderEmail == null || senderEmail.isEmpty) return null;
    return BrevoSettings(apiKey: apiKey, senderEmail: senderEmail);
  }
}

class BrevoDeliveryException implements Exception {
  const BrevoDeliveryException(this.statusCode);

  final int statusCode;

  @override
  String toString() => 'BrevoDeliveryException(status: $statusCode)';
}

class BrevoMailer {
  BrevoMailer({
    required this.settings,
    required this.appUrl,
    required this.client,
    required this.log,
  });

  static final Uri endpoint = Uri.parse('https://api.brevo.com/v3/smtp/email');
  static const senderName = 'Buffd';

  final BrevoSettings? settings;
  final Uri appUrl;
  final http.Client client;
  final void Function(String message) log;

  Future<void> sendRegistrationCode({
    required String email,
    required String code,
  }) {
    return _send(
      email: email,
      subject: 'Seu código para criar a conta no Buffd',
      text:
          'Seu código de confirmação é $code. '
          'Ele vale por $_lifetimeText.',
    );
  }

  Future<void> sendPasswordResetCode({
    required String email,
    required String requestId,
    required String code,
  }) {
    final link = newPasswordLink(requestId: requestId, code: code);
    return _send(
      email: email,
      subject: 'Recupere sua senha do Buffd',
      text:
          'Seu código para criar uma nova senha é $code. '
          'Ele vale por $_lifetimeText.\n\n'
          'Ou abra este link: $link',
    );
  }

  Uri newPasswordLink({required String requestId, required String code}) {
    return appUrl.replace(
      path: '${appUrl.path}/nova-senha',
      queryParameters: {'request': requestId, 'code': code},
    );
  }

  String get _lifetimeText => '${verificationCodeLifetime.inMinutes} minutos';

  Future<void> _send({
    required String email,
    required String subject,
    required String text,
  }) async {
    final settings = this.settings;
    if (settings == null) {
      log('E-mail para $email não enviado (sem brevoApiKey): $text');
      return;
    }
    final response = await client.post(
      endpoint,
      headers: {
        'api-key': settings.apiKey,
        'content-type': 'application/json',
        'accept': 'application/json',
      },
      body: jsonEncode({
        'sender': {'email': settings.senderEmail, 'name': senderName},
        'to': [
          {'email': email},
        ],
        'subject': subject,
        'textContent': text,
      }),
    );
    if (response.statusCode >= 300) {
      throw BrevoDeliveryException(response.statusCode);
    }
  }
}
