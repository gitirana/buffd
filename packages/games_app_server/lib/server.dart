import 'package:games_app_server/src/generated/serverpod.dart';

Future<void> run(List<String> args) async {
  final pod = Serverpod(args);
  await pod.start();
}
