import 'package:buffd_server/src/generated/protocol.dart';

typedef AcceptedVersion = ({LegalDocument document, String version});

const Map<LegalDocument, String> currentLegalVersions = {
  LegalDocument.terms: '2026-12-03',
  LegalDocument.privacy: '2026-12-03',
};

List<LegalDocument> pendingDocuments({
  required Iterable<AcceptedVersion> accepted,
  Map<LegalDocument, String> current = currentLegalVersions,
}) => [
  for (final MapEntry(key: document, value: version) in current.entries)
    if (!accepted.contains((document: document, version: version))) document,
];
