import 'package:buffd_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';

import '../../test_tools/email_auth_tools.dart';
import '../../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given email registration',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      const email = 'player@buffd.test';
      const password = 'secret-password';
      late RecordingMailer mailer;
      late Session session;

      setUp(() async {
        mailer = setUpEmailAuth();
        session = sessionBuilder.build();
        await clearEmailAuthData(session);
      });

      tearDown(() => clearEmailAuthData(sessionBuilder.build()));

      Future<UuidValue> start({
        String address = email,
        int age = 20,
        String? termsVersion,
        String? privacyVersion,
      }) => endpoints.emailIdp.startRegistration(
        sessionBuilder,
        email: address,
        birthDate: yearsAgo(age),
        acceptedTermsVersion: termsVersion ?? currentTermsVersion,
        acceptedPrivacyVersion: privacyVersion ?? currentPrivacyVersion,
      );

      Future<AuthSuccess> register({
        String address = email,
        int age = 20,
      }) async {
        final requestId = await start(address: address, age: age);
        final token = await endpoints.emailIdp.verifyRegistrationCode(
          sessionBuilder,
          accountRequestId: requestId,
          verificationCode: mailer.registrationCodes.last.code,
        );
        return endpoints.emailIdp.finishRegistration(
          sessionBuilder,
          registrationToken: token,
          password: password,
        );
      }

      Future<int> savedRows() async =>
          await EmailAccountRequest.db.count(session) +
          await PendingRegistration.db.count(session) +
          await Account.db.count(session);

      test(
        'when younger than 13 then it is refused without saving data',
        () async {
          await expectLater(
            start(age: 12),
            throwsA(isA<UnderageException>()),
          );

          expect(await savedRows(), 0);
          expect(mailer.registrationCodes, isEmpty);
        },
      );

      test(
        'when the terms version is not the current one then it is refused',
        () async {
          await expectLater(
            start(termsVersion: '2000-01-01'),
            throwsA(isA<OutdatedLegalVersionException>()),
          );
          await expectLater(
            start(privacyVersion: '2000-01-01'),
            throwsA(isA<OutdatedLegalVersionException>()),
          );

          expect(await savedRows(), 0);
        },
      );

      test('when the birth date is missing then it is refused', () async {
        await expectLater(
          endpoints.emailIdp.startRegistration(
            sessionBuilder,
            email: email,
            acceptedTermsVersion: currentTermsVersion,
            acceptedPrivacyVersion: currentPrivacyVersion,
          ),
          throwsA(isA<RegistrationDataRequiredException>()),
        );
      });

      test('when the data is valid then a code is sent to the email', () async {
        await start();

        expect(mailer.registrationCodes.single.email, email);
      });

      test('when the code is wrong then it is refused', () async {
        final requestId = await start();

        await expectLater(
          endpoints.emailIdp.verifyRegistrationCode(
            sessionBuilder,
            accountRequestId: requestId,
            verificationCode: 'wrong-code',
          ),
          throwsA(isA<EmailAccountRequestException>()),
        );
      });

      test(
        'when the code is right then the account and acceptances are saved',
        () async {
          final success = await register(age: 16);

          final account = await Account.db.findFirstRow(
            session,
            where: (t) => t.authUserId.equals(success.authUserId),
          );
          final acceptances = await TermsAcceptance.db.find(
            session,
            where: (t) => t.authUserId.equals(success.authUserId),
          );

          expect(account!.birthDate, yearsAgo(16));
          expect(
            {for (final row in acceptances) (row.document, row.version)},
            {
              (LegalDocument.terms, currentTermsVersion),
              (LegalDocument.privacy, currentPrivacyVersion),
            },
          );
          expect(await PendingRegistration.db.count(session), 0);
        },
      );

      test(
        'when the email has an account then no code is sent',
        () async {
          await register();
          mailer.registrationCodes.clear();

          final requestId = await start();

          expect(requestId, isA<UuidValue>());
          expect(mailer.registrationCodes, isEmpty);
          expect(await PendingRegistration.db.count(session), 0);
        },
      );
    },
  );
}
