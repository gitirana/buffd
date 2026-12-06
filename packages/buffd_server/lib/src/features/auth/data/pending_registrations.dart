import 'package:buffd_server/src/features/auth/domain/session_policy.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:clock/clock.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

Future<void> attachRegistrationData(
  Session session, {
  required UuidValue accountRequestId,
  required DateTime birthDate,
  required String termsVersion,
  required String privacyVersion,
}) async {
  final request = await EmailAccountRequest.db.findById(
    session,
    accountRequestId,
  );
  if (request == null) return;
  await session.db.transaction((transaction) async {
    await PendingRegistration.db.deleteWhere(
      session,
      where: (t) =>
          t.email.equals(request.email) |
          (t.createdAt < clock.now().subtract(verificationCodeLifetime)),
      transaction: transaction,
    );
    await PendingRegistration.db.insertRow(
      session,
      PendingRegistration(
        email: request.email,
        birthDate: birthDate,
        termsVersion: termsVersion,
        privacyVersion: privacyVersion,
      ),
      transaction: transaction,
    );
  });
}

Future<void> recordRegistrationData(
  Session session, {
  required String email,
  required UuidValue authUserId,
  required Transaction? transaction,
}) async {
  final pending = await PendingRegistration.db.findFirstRow(
    session,
    where: (t) => t.email.equals(email),
    transaction: transaction,
  );
  if (pending == null) {
    throw RegistrationDataRequiredException(missing: ['birthDate']);
  }
  await Account.db.insertRow(
    session,
    Account(authUserId: authUserId, birthDate: pending.birthDate),
    transaction: transaction,
  );
  await TermsAcceptance.db.insert(
    session,
    [
      TermsAcceptance(
        authUserId: authUserId,
        document: LegalDocument.terms,
        version: pending.termsVersion,
      ),
      TermsAcceptance(
        authUserId: authUserId,
        document: LegalDocument.privacy,
        version: pending.privacyVersion,
      ),
    ],
    transaction: transaction,
  );
  await PendingRegistration.db.deleteRow(
    session,
    pending,
    transaction: transaction,
  );
}
