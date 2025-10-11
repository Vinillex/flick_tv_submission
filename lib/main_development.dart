import 'package:flick_tv_submission/app/app.dart';
import 'package:flick_tv_submission/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
