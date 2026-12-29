import 'package:aplicacion_upea_2/config/constants/enviroments.dart';
import 'package:aplicacion_upea_2/config/router/app_routes.dart';
import 'package:aplicacion_upea_2/config/theme/app_theme.dart';
import 'package:aplicacion_upea_2/config/theme/dark_mode_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Enviroments.initEnvironment();
  runApp(const ProviderScope(child: MainApp()));
}


class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(darkModeProvider);
    final AppTheme appTheme = AppTheme(isDarkMode:isDarkMode);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: appTheme.obtenerTheme(),
    );
  }
}
