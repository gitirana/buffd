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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;

import '../features/auth/endpoints/auth_config_endpoint.dart' as _ih9mqfq8;
import '../features/auth/endpoints/session_endpoint.dart' as _igru1h5d;
import '../features/health/endpoints/health_endpoint.dart' as _ig92v75k;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'authConfig': _ih9mqfq8.AuthConfigEndpoint()
        ..initialize(
          server,
          'authConfig',
          null,
        ),
      'session': _igru1h5d.SessionEndpoint()
        ..initialize(
          server,
          'session',
          null,
        ),
      'health': _ig92v75k.HealthEndpoint()
        ..initialize(
          server,
          'health',
          null,
        ),
    };
    connectors['authConfig'] = _is.EndpointConnector(
      name: 'authConfig',
      endpoint: endpoints['authConfig']!,
      methodConnectors: {
        'enabledMethods': _is.MethodConnector(
          name: 'enabledMethods',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['authConfig'] as _ih9mqfq8.AuthConfigEndpoint)
                      .enabledMethods(session),
        ),
      },
    );
    connectors['session'] = _is.EndpointConnector(
      name: 'session',
      endpoint: endpoints['session']!,
      methodConnectors: {
        'signOut': _is.MethodConnector(
          name: 'signOut',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['session'] as _igru1h5d.SessionEndpoint)
                  .signOut(session),
        ),
        'signOutEverywhere': _is.MethodConnector(
          name: 'signOutEverywhere',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['session'] as _igru1h5d.SessionEndpoint)
                  .signOutEverywhere(session),
        ),
      },
    );
    connectors['health'] = _is.EndpointConnector(
      name: 'health',
      endpoint: endpoints['health']!,
      methodConnectors: {
        'check': _is.MethodConnector(
          name: 'check',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['health'] as _ig92v75k.HealthEndpoint)
                  .check(session),
        ),
      },
    );
  }
}
