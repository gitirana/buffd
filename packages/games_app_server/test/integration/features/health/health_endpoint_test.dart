import 'package:games_app_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import '../../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the health endpoint', (sessionBuilder, endpoints) {
    test(
      'when checked then it reports ok, api version 1 and a timestamp',
      () async {
        final before = DateTime.now().toUtc();

        final status = await endpoints.health.check(sessionBuilder);

        expect(status.status, HealthState.ok);
        expect(status.serverVersion, isNotEmpty);
        expect(status.apiVersion, 1);
        expect(
          status.checkedAt.isBefore(
            before.subtract(const Duration(seconds: 1)),
          ),
          isFalse,
        );
      },
    );
  });
}
