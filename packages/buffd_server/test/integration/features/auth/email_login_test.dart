import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';

import '../../test_tools/email_auth_tools.dart';
import '../../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given an email account',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      const email = 'player@buffd.test';
      const password = 'secret-password';
      const newPassword = 'another-secret';
      late RecordingMailer mailer;
      late Session session;

      setUp(() async {
        mailer = setUpEmailAuth();
        session = sessionBuilder.build();
        await clearEmailAuthData(session);
        final requestId = await endpoints.emailIdp.startRegistration(
          sessionBuilder,
          email: email,
          birthDate: yearsAgo(20),
          acceptedTermsVersion: currentTermsVersion,
          acceptedPrivacyVersion: currentPrivacyVersion,
        );
        final token = await endpoints.emailIdp.verifyRegistrationCode(
          sessionBuilder,
          accountRequestId: requestId,
          verificationCode: mailer.registrationCodes.last.code,
        );
        await endpoints.emailIdp.finishRegistration(
          sessionBuilder,
          registrationToken: token,
          password: password,
        );
      });

      tearDown(() => clearEmailAuthData(sessionBuilder.build()));

      Future<AuthSuccess> login({String address = email, String? secret}) =>
          endpoints.emailIdp.login(
            sessionBuilder,
            email: address,
            password: secret ?? password,
          );

      Matcher failsWith(EmailAccountLoginExceptionReason reason) => throwsA(
        isA<EmailAccountLoginException>().having(
          (e) => e.reason,
          'reason',
          reason,
        ),
      );

      test('when the password is right then a session is created', () async {
        final success = await login();

        expect(await isValidToken(session, success.token), isTrue);
      });

      test(
        'when the password or the email is wrong then the error is the same',
        () async {
          await expectLater(
            login(secret: 'wrong-password'),
            failsWith(EmailAccountLoginExceptionReason.invalidCredentials),
          );
          await expectLater(
            login(address: 'nobody@buffd.test'),
            failsWith(EmailAccountLoginExceptionReason.invalidCredentials),
          );
        },
      );

      test(
        'when 5 logins fail within 15 minutes then login is blocked',
        () async {
          for (var attempt = 0; attempt < 5; attempt++) {
            await expectLater(
              login(secret: 'wrong-password'),
              failsWith(EmailAccountLoginExceptionReason.invalidCredentials),
            );
          }

          await expectLater(
            login(),
            failsWith(EmailAccountLoginExceptionReason.tooManyAttempts),
          );
        },
      );

      test(
        'when resetting an unknown email then the answer looks the same',
        () async {
          final known = await endpoints.emailIdp.startPasswordReset(
            sessionBuilder,
            email: email,
          );
          final unknown = await endpoints.emailIdp.startPasswordReset(
            sessionBuilder,
            email: 'nobody@buffd.test',
          );

          expect(known, isA<UuidValue>());
          expect(unknown, isA<UuidValue>());
          expect(mailer.passwordResetCodes.map((sent) => sent.email), [email]);
        },
      );

      test(
        'when the password is reset then every session ends',
        () async {
          final first = await login();
          final second = await login();

          final requestId = await endpoints.emailIdp.startPasswordReset(
            sessionBuilder,
            email: email,
          );
          final resetToken = await endpoints.emailIdp.verifyPasswordResetCode(
            sessionBuilder,
            passwordResetRequestId: requestId,
            verificationCode: mailer.passwordResetCodes.single.code,
          );
          await endpoints.emailIdp.finishPasswordReset(
            sessionBuilder,
            finishPasswordResetToken: resetToken,
            newPassword: newPassword,
          );

          expect(mailer.passwordResetCodes.single.requestId, requestId.uuid);
          expect(await isValidToken(session, first.token), isFalse);
          expect(await isValidToken(session, second.token), isFalse);
          await expectLater(
            login(),
            failsWith(EmailAccountLoginExceptionReason.invalidCredentials),
          );
          expect(
            await isValidToken(
              session,
              (await login(secret: newPassword)).token,
            ),
            isTrue,
          );
        },
      );
    },
  );
}
