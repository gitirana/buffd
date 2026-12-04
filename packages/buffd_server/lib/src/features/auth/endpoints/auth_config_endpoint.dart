import 'package:buffd_server/src/features/auth/domain/enabled_login_methods.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

class AuthConfigEndpoint extends Endpoint {
  Future<List<LoginMethod>> enabledMethods(Session session) async {
    return enabledLoginMethods((key) => session.passwords[key]);
  }
}
