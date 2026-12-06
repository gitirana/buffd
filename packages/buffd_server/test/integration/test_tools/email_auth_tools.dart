import 'package:buffd_server/src/features/auth/auth.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

class SentCode {
  const SentCode({required this.email, required this.code, this.requestId});

  final String email;
  final String code;
  final String? requestId;
}

class RecordingMailer implements BrevoMailer {
  final List<SentCode> registrationCodes = [];
  final List<SentCode> passwordResetCodes = [];

  @override
  Future<void> sendRegistrationCode({
    required String email,
    required String code,
  }) async {
    registrationCodes.add(SentCode(email: email, code: code));
  }

  @override
  Future<void> sendPasswordResetCode({
    required String email,
    required String requestId,
    required String code,
  }) async {
    passwordResetCodes.add(
      SentCode(email: email, code: code, requestId: requestId),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

RecordingMailer setUpEmailAuth() {
  final mailer = RecordingMailer();
  AuthServices.set(
    tokenManagerBuilders: [
      buffdSessionsConfig(sessionKeyHashPepper: 'test-session-pepper'),
    ],
    identityProviderBuilders: [buffdEmailIdpConfig(mailer)],
  );
  return mailer;
}

DateTime yearsAgo(int years) {
  final now = DateTime.now().toUtc();
  return DateTime.utc(now.year - years, now.month, now.day);
}

String get currentTermsVersion => currentLegalVersions[LegalDocument.terms]!;

String get currentPrivacyVersion =>
    currentLegalVersions[LegalDocument.privacy]!;

Future<bool> isValidToken(Session session, String token) async =>
    await AuthServices.instance.authenticationHandler(session, token) != null;
