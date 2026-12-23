import 'package:buffd_server/src/features/auth/data/pending_registrations.dart';
import 'package:buffd_server/src/features/auth/domain/age_policy.dart';
import 'package:buffd_server/src/features/auth/domain/legal_versions.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:clock/clock.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

class EmailIdpEndpoint extends EmailIdpBaseEndpoint {
  @override
  Future<UuidValue> startRegistration(
    Session session, {
    required String email,
    DateTime? birthDate,
    String? acceptedTermsVersion,
    String? acceptedPrivacyVersion,
  }) async {
    if (birthDate == null) {
      throw RegistrationDataRequiredException(missing: ['birthDate']);
    }
    _checkAge(birthDate);
    final termsVersion = acceptedTermsVersion ?? '';
    final privacyVersion = acceptedPrivacyVersion ?? '';
    _checkLegalVersions(terms: termsVersion, privacy: privacyVersion);
    final accountRequestId = await super.startRegistration(
      session,
      email: email,
    );
    await attachRegistrationData(
      session,
      accountRequestId: accountRequestId,
      birthDate: birthDate,
      termsVersion: termsVersion,
      privacyVersion: privacyVersion,
    );
    return accountRequestId;
  }

  void _checkAge(DateTime birthDate) {
    final group = ageGroupOn(birthDate: birthDate, today: clock.now().toUtc());
    if (group == AgeGroup.refused) {
      throw UnderageException(minimumAge: minimumAge);
    }
  }

  void _checkLegalVersions({required String terms, required String privacy}) {
    final pending = pendingDocuments(
      accepted: [
        (document: LegalDocument.terms, version: terms),
        (document: LegalDocument.privacy, version: privacy),
      ],
    );
    if (pending.isNotEmpty) {
      throw OutdatedLegalVersionException(pending: pending);
    }
  }
}
