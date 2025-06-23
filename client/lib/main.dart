import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:toolbox_client/theme.dart';
import 'control/router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final savedThemeMode = await AdaptiveTheme.getThemeMode();

  runApp(
      ProviderScope(
          child: AdaptiveTheme(
            light: CUSTOM_LIGHT_THEME,
            dark: CUSTOM_DARK_THEME,
            initial: savedThemeMode ?? AdaptiveThemeMode.dark,
            builder: (theme, darkTheme) => MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'ToolBox',
              theme: theme,
              darkTheme: darkTheme,
              routerDelegate: AppRouter().router.routerDelegate,
              routeInformationProvider: AppRouter().router.routeInformationProvider,
              routeInformationParser: AppRouter().router.routeInformationParser,
              // routerConfig: AppRouter().router,
            ),
          )
      )
  );
}
