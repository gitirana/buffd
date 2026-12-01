import 'package:games_app_server/src/features/health/domain/database_probe.dart';
import 'package:serverpod/serverpod.dart';

DatabaseProbe sessionDatabaseProbe(Session session) {
  return () async {
    final result = await session.db.unsafeQuery('SELECT 1');
    return result.isNotEmpty;
  };
}
