/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;

import 'package:buffd_client/src/protocol/features/auth/models/login_method.dart'
    as _im62resq;
import 'package:buffd_client/src/protocol/features/health/models/health_check_result.dart'
    as _ij7aszc1;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointAuthConfig extends _isc.EndpointRef {
  EndpointAuthConfig(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'authConfig';

  _ida.Future<List<_im62resq.LoginMethod>> enabledMethods() =>
      caller.callServerEndpoint<List<_im62resq.LoginMethod>>(
        'authConfig',
        'enabledMethods',
        {},
      );
}

/// {@category Endpoint}
class EndpointSession extends _isc.EndpointRef {
  EndpointSession(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'session';

  _ida.Future<void> signOut() => caller.callServerEndpoint<void>(
    'session',
    'signOut',
    {},
  );

  _ida.Future<void> signOutEverywhere() => caller.callServerEndpoint<void>(
    'session',
    'signOutEverywhere',
    {},
  );
}

/// {@category Endpoint}
class EndpointHealth extends _isc.EndpointRef {
  EndpointHealth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'health';

  _ida.Future<_ij7aszc1.HealthCheckResult> check() =>
      caller.callServerEndpoint<_ij7aszc1.HealthCheckResult>(
        'health',
        'check',
        {},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_core = _iacc.Caller(client);
    serverpod_auth_idp = _iaic.Caller(client);
  }

  late final _iacc.Caller serverpod_auth_core;

  late final _iaic.Caller serverpod_auth_idp;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    authConfig = EndpointAuthConfig(this);
    session = EndpointSession(this);
    health = EndpointHealth(this);
    modules = Modules(this);
  }

  late final EndpointAuthConfig authConfig;

  late final EndpointSession session;

  late final EndpointHealth health;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'authConfig': authConfig,
    'session': session,
    'health': health,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_core': modules.serverpod_auth_core,
    'serverpod_auth_idp': modules.serverpod_auth_idp,
  };
}
