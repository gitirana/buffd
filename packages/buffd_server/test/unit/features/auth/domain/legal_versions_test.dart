import 'package:buffd_server/src/features/auth/domain/legal_versions.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  const current = {
    LegalDocument.terms: '2026-06-01',
    LegalDocument.privacy: '2026-06-01',
  };

  List<LegalDocument> pendingFor(List<AcceptedVersion> accepted) =>
      pendingDocuments(accepted: accepted, current: current);

  test('nothing is pending when both current versions were accepted', () {
    final pending = pendingFor([
      (document: LegalDocument.terms, version: '2026-06-01'),
      (document: LegalDocument.privacy, version: '2026-06-01'),
    ]);

    expect(pending, isEmpty);
  });

  test('both documents are pending when nothing was accepted', () {
    expect(pendingFor([]), [LegalDocument.terms, LegalDocument.privacy]);
  });

  test('terms are pending when only an older version was accepted', () {
    final pending = pendingFor([
      (document: LegalDocument.terms, version: '2025-01-01'),
      (document: LegalDocument.privacy, version: '2026-06-01'),
    ]);

    expect(pending, [LegalDocument.terms]);
  });

  test('privacy is pending when it is missing', () {
    final pending = pendingFor([
      (document: LegalDocument.terms, version: '2026-06-01'),
    ]);

    expect(pending, [LegalDocument.privacy]);
  });

  test('every legal document has a current version on the server', () {
    expect(currentLegalVersions.keys, containsAll(LegalDocument.values));
  });
}
