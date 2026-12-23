import 'package:buffd_server/src/features/auth/data/brevo_mailer.dart';
import 'package:buffd_server/src/features/auth/data/pending_registrations.dart';
import 'package:buffd_server/src/features/auth/domain/enabled_login_methods.dart';
import 'package:buffd_server/src/features/auth/domain/session_policy.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/apple.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

ServerSideSessionsConfig buffdSessionsConfig({
  required String sessionKeyHashPepper,
}) {
  return ServerSideSessionsConfig(
    sessionKeyHashPepper: sessionKeyHashPepper,
    defaultSessionInactivityTimeout: sessionInactivityTimeout,
  );
}

void initializeBuffdAuth(Serverpod pod, {required BrevoMailer mailer}) {
  final methods = enabledLoginMethods(pod.getPassword);
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      buffdSessionsConfig(
        sessionKeyHashPepper: _requiredPassword(
          pod,
          'serverSideSessionKeyHashPepper',
        ),
      ),
    ],
    identityProviderBuilders: [
      buffdEmailIdpConfig(mailer),
      if (methods.contains(LoginMethod.google)) GoogleIdpConfigFromPasswords(),
      if (methods.contains(LoginMethod.apple)) AppleIdpConfigFromPasswords(),
    ],
  );
}

EmailIdpConfig buffdEmailIdpConfig(BrevoMailer mailer) {
  return EmailIdpConfigFromPasswords(
    failedLoginRateLimit: const RateLimit(
      maxAttempts: maxFailedLogins,
      timeframe: failedLoginWindow,
    ),
    onAfterAccountCreated:
        (
          session, {
          required email,
          required authUserId,
          required emailAccountId,
          required transaction,
        }) => recordRegistrationData(
          session,
          email: email,
          authUserId: authUserId,
          transaction: transaction,
        ),
    sendRegistrationVerificationCode: (
      session, {
      required email,
      required accountRequestId,
      required verificationCode,
      required transaction,
    }) => mailer.sendRegistrationCode(email: email, code: verificationCode),
    sendPasswordResetVerificationCode:
        (
          session, {
          required email,
          required passwordResetRequestId,
          required verificationCode,
          required transaction,
        }) => mailer.sendPasswordResetCode(
          email: email,
          requestId: passwordResetRequestId.uuid,
          code: verificationCode,
        ),
  );
}

String _requiredPassword(Serverpod pod, String key) {
  final password = pod.getPassword(key);
  if (password == null || password.isEmpty) {
    throw StateError('Missing password "$key" in passwords.yaml');
  }
  return password;
}
