import 'package:flutter/widgets.dart';
import 'package:flutter_clean_architecture/bootstrap.dart';
import 'package:flutter_clean_architecture/features/app/app.dart';
import 'package:flutter_clean_architecture/injection/injector.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await setupInjector();

  await bootstrap(() => const App());
}
