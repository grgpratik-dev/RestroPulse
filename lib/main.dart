import 'package:restropulse/src/app/bootstrap.dart';
import 'package:restropulse/src/app/app.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
