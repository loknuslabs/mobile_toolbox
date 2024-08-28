import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'control/router.dart';
import 'package:yaru/yaru.dart' as yaru;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final savedThemeMode = await AdaptiveTheme.getThemeMode();

  runApp(
      ProviderScope(
          child: AdaptiveTheme(
            light: yaru.yaruLight,
            dark: yaru.yaruDark,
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
