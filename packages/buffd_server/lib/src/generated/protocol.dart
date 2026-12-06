/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:buffd_server/src/generated/features/auth/models/login_method.dart'
    as _iicirbvk;
import 'package:buffd_server/src/generated/features/profile/models/platform.dart'
    as _ifaqasts;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;

import 'features/auth/models/account.dart' as _ig4twvct;
import 'features/auth/models/legal_document.dart' as _ireoi2sn;
import 'features/auth/models/login_method.dart' as _i7mccmwg;
import 'features/auth/models/outdated_legal_version_exception.dart'
    as _itftoyw6;
import 'features/auth/models/pending_registration.dart' as _i16iubp1;
import 'features/auth/models/registration_data_required_exception.dart'
    as _i0rs0dyk;
import 'features/auth/models/terms_acceptance.dart' as _ih3vz85u;
import 'features/auth/models/underage_exception.dart' as _ihois3px;
import 'features/health/models/health_check_result.dart' as _im07xg1i;
import 'features/health/models/health_state.dart' as _i7era96d;
import 'features/profile/models/invalid_username_exception.dart' as _iacevy2x;
import 'features/profile/models/platform.dart' as _ihfle6wn;
import 'features/profile/models/profile.dart' as _iw056e7o;
import 'features/profile/models/profile_already_exists_exception.dart'
    as _imzsfs01;
import 'features/profile/models/profile_platform.dart' as _iazq3uag;
import 'features/profile/models/profile_stats.dart' as _ikpfn4kg;
import 'features/profile/models/profile_view.dart' as _iz6nlxkl;
import 'features/profile/models/profile_visibility.dart' as _i9d3wh11;
import 'features/profile/models/username_availability.dart' as _i1cbafos;
import 'features/profile/models/username_taken_exception.dart' as _iz16rj5l;
import 'features/safety/models/report_reason.dart' as _ipkczb64;
import 'features/safety/models/report_status.dart' as _ikkfng4h;
export 'features/auth/models/account.dart';
export 'features/auth/models/legal_document.dart';
export 'features/auth/models/login_method.dart';
export 'features/auth/models/outdated_legal_version_exception.dart';
export 'features/auth/models/pending_registration.dart';
export 'features/auth/models/registration_data_required_exception.dart';
export 'features/auth/models/terms_acceptance.dart';
export 'features/auth/models/underage_exception.dart';
export 'features/health/models/health_check_result.dart';
export 'features/health/models/health_state.dart';
export 'features/profile/models/invalid_username_exception.dart';
export 'features/profile/models/platform.dart';
export 'features/profile/models/profile.dart';
export 'features/profile/models/profile_already_exists_exception.dart';
export 'features/profile/models/profile_platform.dart';
export 'features/profile/models/profile_stats.dart';
export 'features/profile/models/profile_view.dart';
export 'features/profile/models/profile_visibility.dart';
export 'features/profile/models/username_availability.dart';
export 'features/profile/models/username_taken_exception.dart';
export 'features/safety/models/report_reason.dart';
export 'features/safety/models/report_status.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ig4twvct.Account>,
          _is.getType<_ireoi2sn.LegalDocument>,
          _is.getType<_i7mccmwg.LoginMethod>,
          _is.getType<_itftoyw6.OutdatedLegalVersionException>,
          _is.getType<_i16iubp1.PendingRegistration>,
          _is.getType<_i0rs0dyk.RegistrationDataRequiredException>,
          _is.getType<_ih3vz85u.TermsAcceptance>,
          _is.getType<_ihois3px.UnderageException>,
          _is.getType<_im07xg1i.HealthCheckResult>,
          _is.getType<_i7era96d.HealthState>,
          _is.getType<_iacevy2x.InvalidUsernameException>,
          _is.getType<_ihfle6wn.Platform>,
          _is.getType<_iw056e7o.Profile>,
          _is.getType<_imzsfs01.ProfileAlreadyExistsException>,
          _is.getType<_iazq3uag.ProfilePlatform>,
          _is.getType<_ikpfn4kg.ProfileStats>,
          _is.getType<_iz6nlxkl.ProfileView>,
          _is.getType<_i9d3wh11.ProfileVisibility>,
          _is.getType<_i1cbafos.UsernameAvailability>,
          _is.getType<_iz16rj5l.UsernameTakenException>,
          _is.getType<_ipkczb64.ReportReason>,
          _is.getType<_ikkfng4h.ReportStatus>,
          _is.getType<_ig4twvct.Account?>,
          _is.getType<_ireoi2sn.LegalDocument?>,
          _is.getType<_i7mccmwg.LoginMethod?>,
          _is.getType<_itftoyw6.OutdatedLegalVersionException?>,
          _is.getType<_i16iubp1.PendingRegistration?>,
          _is.getType<_i0rs0dyk.RegistrationDataRequiredException?>,
          _is.getType<_ih3vz85u.TermsAcceptance?>,
          _is.getType<_ihois3px.UnderageException?>,
          _is.getType<_im07xg1i.HealthCheckResult?>,
          _is.getType<_i7era96d.HealthState?>,
          _is.getType<_iacevy2x.InvalidUsernameException?>,
          _is.getType<_ihfle6wn.Platform?>,
          _is.getType<_iw056e7o.Profile?>,
          _is.getType<_imzsfs01.ProfileAlreadyExistsException?>,
          _is.getType<_iazq3uag.ProfilePlatform?>,
          _is.getType<_ikpfn4kg.ProfileStats?>,
          _is.getType<_iz6nlxkl.ProfileView?>,
          _is.getType<_i9d3wh11.ProfileVisibility?>,
          _is.getType<_i1cbafos.UsernameAvailability?>,
          _is.getType<_iz16rj5l.UsernameTakenException?>,
          _is.getType<_ipkczb64.ReportReason?>,
          _is.getType<_ikkfng4h.ReportStatus?>,
          _is.getType<List<_ireoi2sn.LegalDocument>>,
          _is.getType<List<String>>,
          _is.getType<List<_ihfle6wn.Platform>>,
          _is.getType<List<_iicirbvk.LoginMethod>>,
          _is.getType<List<_ifaqasts.Platform>>,
        ],
        modules: const [
          _iacs.Protocol.new,
          _iais.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Account',
          'LegalDocument',
          'LoginMethod',
          'OutdatedLegalVersionException',
          'PendingRegistration',
          'RegistrationDataRequiredException',
          'TermsAcceptance',
          'UnderageException',
          'HealthCheckResult',
          'HealthState',
          'InvalidUsernameException',
          'Platform',
          'Profile',
          'ProfileAlreadyExistsException',
          'ProfilePlatform',
          'ProfileStats',
          'ProfileView',
          'ProfileVisibility',
          'UsernameAvailability',
          'UsernameTakenException',
          'ReportReason',
          'ReportStatus',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'account',
      dartName: 'Account',
      schema: 'public',
      module: 'buffd',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'birthDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'account_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'account_auth_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'pending_registration',
      dartName: 'PendingRegistration',
      schema: 'public',
      module: 'buffd',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'birthDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'termsVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'privacyVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'pending_registration_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'profile',
      dartName: 'Profile',
      schema: 'public',
      module: 'buffd',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'username',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'usernameLower',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'avatarPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'visibility',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ProfileVisibility',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'profile_auth_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'profile_username_lower_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'usernameLower',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'profile_platform',
      dartName: 'ProfilePlatform',
      schema: 'public',
      module: 'buffd',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'platform',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Platform',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'profile_platform_fk_0',
          columns: ['profileId'],
          referenceTable: 'profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'profile_platform_profile_platform_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'profileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'platform',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'terms_acceptance',
      dartName: 'TermsAcceptance',
      schema: 'public',
      module: 'buffd',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'document',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LegalDocument',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'terms_acceptance_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'terms_acceptance_user_document_version_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'document',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'version',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ig4twvct.Account) {
      return _ig4twvct.Account.fromJson(data) as T;
    }
    if (t == _ireoi2sn.LegalDocument) {
      return _ireoi2sn.LegalDocument.fromJson(data) as T;
    }
    if (t == _i7mccmwg.LoginMethod) {
      return _i7mccmwg.LoginMethod.fromJson(data) as T;
    }
    if (t == _itftoyw6.OutdatedLegalVersionException) {
      return _itftoyw6.OutdatedLegalVersionException.fromJson(data) as T;
    }
    if (t == _i16iubp1.PendingRegistration) {
      return _i16iubp1.PendingRegistration.fromJson(data) as T;
    }
    if (t == _i0rs0dyk.RegistrationDataRequiredException) {
      return _i0rs0dyk.RegistrationDataRequiredException.fromJson(data) as T;
    }
    if (t == _ih3vz85u.TermsAcceptance) {
      return _ih3vz85u.TermsAcceptance.fromJson(data) as T;
    }
    if (t == _ihois3px.UnderageException) {
      return _ihois3px.UnderageException.fromJson(data) as T;
    }
    if (t == _im07xg1i.HealthCheckResult) {
      return _im07xg1i.HealthCheckResult.fromJson(data) as T;
    }
    if (t == _i7era96d.HealthState) {
      return _i7era96d.HealthState.fromJson(data) as T;
    }
    if (t == _iacevy2x.InvalidUsernameException) {
      return _iacevy2x.InvalidUsernameException.fromJson(data) as T;
    }
    if (t == _ihfle6wn.Platform) {
      return _ihfle6wn.Platform.fromJson(data) as T;
    }
    if (t == _iw056e7o.Profile) {
      return _iw056e7o.Profile.fromJson(data) as T;
    }
    if (t == _imzsfs01.ProfileAlreadyExistsException) {
      return _imzsfs01.ProfileAlreadyExistsException.fromJson(data) as T;
    }
    if (t == _iazq3uag.ProfilePlatform) {
      return _iazq3uag.ProfilePlatform.fromJson(data) as T;
    }
    if (t == _ikpfn4kg.ProfileStats) {
      return _ikpfn4kg.ProfileStats.fromJson(data) as T;
    }
    if (t == _iz6nlxkl.ProfileView) {
      return _iz6nlxkl.ProfileView.fromJson(data) as T;
    }
    if (t == _i9d3wh11.ProfileVisibility) {
      return _i9d3wh11.ProfileVisibility.fromJson(data) as T;
    }
    if (t == _i1cbafos.UsernameAvailability) {
      return _i1cbafos.UsernameAvailability.fromJson(data) as T;
    }
    if (t == _iz16rj5l.UsernameTakenException) {
      return _iz16rj5l.UsernameTakenException.fromJson(data) as T;
    }
    if (t == _ipkczb64.ReportReason) {
      return _ipkczb64.ReportReason.fromJson(data) as T;
    }
    if (t == _ikkfng4h.ReportStatus) {
      return _ikkfng4h.ReportStatus.fromJson(data) as T;
    }
    if (t == _is.getType<_ig4twvct.Account?>()) {
      return (data != null ? _ig4twvct.Account.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ireoi2sn.LegalDocument?>()) {
      return (data != null ? _ireoi2sn.LegalDocument.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7mccmwg.LoginMethod?>()) {
      return (data != null ? _i7mccmwg.LoginMethod.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itftoyw6.OutdatedLegalVersionException?>()) {
      return (data != null
              ? _itftoyw6.OutdatedLegalVersionException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i16iubp1.PendingRegistration?>()) {
      return (data != null
              ? _i16iubp1.PendingRegistration.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0rs0dyk.RegistrationDataRequiredException?>()) {
      return (data != null
              ? _i0rs0dyk.RegistrationDataRequiredException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ih3vz85u.TermsAcceptance?>()) {
      return (data != null ? _ih3vz85u.TermsAcceptance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihois3px.UnderageException?>()) {
      return (data != null ? _ihois3px.UnderageException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im07xg1i.HealthCheckResult?>()) {
      return (data != null ? _im07xg1i.HealthCheckResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7era96d.HealthState?>()) {
      return (data != null ? _i7era96d.HealthState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iacevy2x.InvalidUsernameException?>()) {
      return (data != null
              ? _iacevy2x.InvalidUsernameException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihfle6wn.Platform?>()) {
      return (data != null ? _ihfle6wn.Platform.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw056e7o.Profile?>()) {
      return (data != null ? _iw056e7o.Profile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imzsfs01.ProfileAlreadyExistsException?>()) {
      return (data != null
              ? _imzsfs01.ProfileAlreadyExistsException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iazq3uag.ProfilePlatform?>()) {
      return (data != null ? _iazq3uag.ProfilePlatform.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikpfn4kg.ProfileStats?>()) {
      return (data != null ? _ikpfn4kg.ProfileStats.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iz6nlxkl.ProfileView?>()) {
      return (data != null ? _iz6nlxkl.ProfileView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9d3wh11.ProfileVisibility?>()) {
      return (data != null ? _i9d3wh11.ProfileVisibility.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1cbafos.UsernameAvailability?>()) {
      return (data != null
              ? _i1cbafos.UsernameAvailability.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iz16rj5l.UsernameTakenException?>()) {
      return (data != null
              ? _iz16rj5l.UsernameTakenException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipkczb64.ReportReason?>()) {
      return (data != null ? _ipkczb64.ReportReason.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikkfng4h.ReportStatus?>()) {
      return (data != null ? _ikkfng4h.ReportStatus.fromJson(data) : null) as T;
    }
    if (t == List<_ireoi2sn.LegalDocument>) {
      return (data as List)
              .map((e) => deserialize<_ireoi2sn.LegalDocument>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ihfle6wn.Platform>) {
      return (data as List)
              .map((e) => deserialize<_ihfle6wn.Platform>(e))
              .toList()
          as T;
    }
    if (t == List<_iicirbvk.LoginMethod>) {
      return (data as List)
              .map((e) => deserialize<_iicirbvk.LoginMethod>(e))
              .toList()
          as T;
    }
    if (t == List<_ifaqasts.Platform>) {
      return (data as List)
              .map((e) => deserialize<_ifaqasts.Platform>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ig4twvct.Account => 'Account',
      _ireoi2sn.LegalDocument => 'LegalDocument',
      _i7mccmwg.LoginMethod => 'LoginMethod',
      _itftoyw6.OutdatedLegalVersionException =>
        'OutdatedLegalVersionException',
      _i16iubp1.PendingRegistration => 'PendingRegistration',
      _i0rs0dyk.RegistrationDataRequiredException =>
        'RegistrationDataRequiredException',
      _ih3vz85u.TermsAcceptance => 'TermsAcceptance',
      _ihois3px.UnderageException => 'UnderageException',
      _im07xg1i.HealthCheckResult => 'HealthCheckResult',
      _i7era96d.HealthState => 'HealthState',
      _iacevy2x.InvalidUsernameException => 'InvalidUsernameException',
      _ihfle6wn.Platform => 'Platform',
      _iw056e7o.Profile => 'Profile',
      _imzsfs01.ProfileAlreadyExistsException =>
        'ProfileAlreadyExistsException',
      _iazq3uag.ProfilePlatform => 'ProfilePlatform',
      _ikpfn4kg.ProfileStats => 'ProfileStats',
      _iz6nlxkl.ProfileView => 'ProfileView',
      _i9d3wh11.ProfileVisibility => 'ProfileVisibility',
      _i1cbafos.UsernameAvailability => 'UsernameAvailability',
      _iz16rj5l.UsernameTakenException => 'UsernameTakenException',
      _ipkczb64.ReportReason => 'ReportReason',
      _ikkfng4h.ReportStatus => 'ReportStatus',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('buffd.', '');
    }

    switch (data) {
      case _ig4twvct.Account():
        return 'Account';
      case _ireoi2sn.LegalDocument():
        return 'LegalDocument';
      case _i7mccmwg.LoginMethod():
        return 'LoginMethod';
      case _itftoyw6.OutdatedLegalVersionException():
        return 'OutdatedLegalVersionException';
      case _i16iubp1.PendingRegistration():
        return 'PendingRegistration';
      case _i0rs0dyk.RegistrationDataRequiredException():
        return 'RegistrationDataRequiredException';
      case _ih3vz85u.TermsAcceptance():
        return 'TermsAcceptance';
      case _ihois3px.UnderageException():
        return 'UnderageException';
      case _im07xg1i.HealthCheckResult():
        return 'HealthCheckResult';
      case _i7era96d.HealthState():
        return 'HealthState';
      case _iacevy2x.InvalidUsernameException():
        return 'InvalidUsernameException';
      case _ihfle6wn.Platform():
        return 'Platform';
      case _iw056e7o.Profile():
        return 'Profile';
      case _imzsfs01.ProfileAlreadyExistsException():
        return 'ProfileAlreadyExistsException';
      case _iazq3uag.ProfilePlatform():
        return 'ProfilePlatform';
      case _ikpfn4kg.ProfileStats():
        return 'ProfileStats';
      case _iz6nlxkl.ProfileView():
        return 'ProfileView';
      case _i9d3wh11.ProfileVisibility():
        return 'ProfileVisibility';
      case _i1cbafos.UsernameAvailability():
        return 'UsernameAvailability';
      case _iz16rj5l.UsernameTakenException():
        return 'UsernameTakenException';
      case _ipkczb64.ReportReason():
        return 'ReportReason';
      case _ikkfng4h.ReportStatus():
        return 'ReportStatus';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Account') {
      return deserialize<_ig4twvct.Account>(data['data']);
    }
    if (dataClassName == 'LegalDocument') {
      return deserialize<_ireoi2sn.LegalDocument>(data['data']);
    }
    if (dataClassName == 'LoginMethod') {
      return deserialize<_i7mccmwg.LoginMethod>(data['data']);
    }
    if (dataClassName == 'OutdatedLegalVersionException') {
      return deserialize<_itftoyw6.OutdatedLegalVersionException>(data['data']);
    }
    if (dataClassName == 'PendingRegistration') {
      return deserialize<_i16iubp1.PendingRegistration>(data['data']);
    }
    if (dataClassName == 'RegistrationDataRequiredException') {
      return deserialize<_i0rs0dyk.RegistrationDataRequiredException>(
        data['data'],
      );
    }
    if (dataClassName == 'TermsAcceptance') {
      return deserialize<_ih3vz85u.TermsAcceptance>(data['data']);
    }
    if (dataClassName == 'UnderageException') {
      return deserialize<_ihois3px.UnderageException>(data['data']);
    }
    if (dataClassName == 'HealthCheckResult') {
      return deserialize<_im07xg1i.HealthCheckResult>(data['data']);
    }
    if (dataClassName == 'HealthState') {
      return deserialize<_i7era96d.HealthState>(data['data']);
    }
    if (dataClassName == 'InvalidUsernameException') {
      return deserialize<_iacevy2x.InvalidUsernameException>(data['data']);
    }
    if (dataClassName == 'Platform') {
      return deserialize<_ihfle6wn.Platform>(data['data']);
    }
    if (dataClassName == 'Profile') {
      return deserialize<_iw056e7o.Profile>(data['data']);
    }
    if (dataClassName == 'ProfileAlreadyExistsException') {
      return deserialize<_imzsfs01.ProfileAlreadyExistsException>(data['data']);
    }
    if (dataClassName == 'ProfilePlatform') {
      return deserialize<_iazq3uag.ProfilePlatform>(data['data']);
    }
    if (dataClassName == 'ProfileStats') {
      return deserialize<_ikpfn4kg.ProfileStats>(data['data']);
    }
    if (dataClassName == 'ProfileView') {
      return deserialize<_iz6nlxkl.ProfileView>(data['data']);
    }
    if (dataClassName == 'ProfileVisibility') {
      return deserialize<_i9d3wh11.ProfileVisibility>(data['data']);
    }
    if (dataClassName == 'UsernameAvailability') {
      return deserialize<_i1cbafos.UsernameAvailability>(data['data']);
    }
    if (dataClassName == 'UsernameTakenException') {
      return deserialize<_iz16rj5l.UsernameTakenException>(data['data']);
    }
    if (dataClassName == 'ReportReason') {
      return deserialize<_ipkczb64.ReportReason>(data['data']);
    }
    if (dataClassName == 'ReportStatus') {
      return deserialize<_ikkfng4h.ReportStatus>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iacs.Protocol().registerHostProtocol('buffd', this);
    _iais.Protocol().registerHostProtocol('buffd', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ig4twvct.Account:
        return _ig4twvct.Account.t;
      case _i16iubp1.PendingRegistration:
        return _i16iubp1.PendingRegistration.t;
      case _ih3vz85u.TermsAcceptance:
        return _ih3vz85u.TermsAcceptance.t;
      case _iw056e7o.Profile:
        return _iw056e7o.Profile.t;
      case _iazq3uag.ProfilePlatform:
        return _iazq3uag.ProfilePlatform.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'buffd';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
