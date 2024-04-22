import 'package:client/view/pages/home_page.dart';
import 'package:client/view/pages/in_development_page.dart';
import 'package:client/view/pages/qr_code_page.dart';
import 'package:client/view/pages/settings_page.dart';
import 'package:client/view/pages/streaming_services_page.dart';
import 'package:client/view/pages/vigenere_page.dart';
import 'package:client/view/pages/workout_track.dart';
import 'package:flutter/material.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/services.dart';
import 'package:yaru/yaru.dart' as yaru;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vrouter/vrouter.dart';


class CustRouter extends ConsumerWidget {

  final AdaptiveThemeMode? savedThemeMode;

  const CustRouter({Key? key, this.savedThemeMode}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Before we build anything, get or create our user
    //ref.watch(ScadaUserProvider.notifier);

    return AdaptiveTheme(
      light: yaru.yaruBlueLight,
      dark: yaru.yaruBlueDark,
      initial: savedThemeMode ?? AdaptiveThemeMode.dark,
      builder: (theme, darkTheme) =>  VRouter(
        debugShowCheckedModeBanner: false,
        initialUrl: "/",
        title: 'Toolbox',
        theme: theme,
        darkTheme: darkTheme,
        localizationsDelegates: const [
          // AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en', ''), // English, no country code
          Locale('es', ''), // Spanish, no country code
        ],
        routes: [
          VPopHandler(
              onPop: (vRedirector) async {
                if (vRedirector.historyCanBack()) {
                  vRedirector.historyBack();
                }else{
                  vRedirector.to('/');
                }
              },
              onSystemPop: (vRedirector) async {
                if (vRedirector.historyCanBack()) {
                  vRedirector.historyBack();
                } else {
                  // exit app if theres no history
                  SystemNavigator.pop(); // fixme this only works for android
                }
              },
              stackedRoutes: [
                VWidget(
                  path: "/",
                  name: "Home",
                  widget: const HomePage(),
                ),
                VWidget(
                  path: "/qr_codes",
                  name: "QR Codes",
                  widget: const QRCodePage(),
                ),
                VWidget(
                  path: "/streaming_data",
                  name: "Streaming Data",
                  widget: const StreamingServicesPage(),
                ),
                VWidget(
                    path: "/vigenere",
                    name: "Vigenere",
                    widget: const VigenerePage(),
                ),
                VWidget(
                  path: "/server",
                  name: "Server Health",
                  widget: const UnknownPage(),
                ),
                VWidget(
                    path: "/car_locator",
                    name: "Car Locator",
                    widget: const UnknownPage()
                ),
                VWidget(
                  path: "/door_status",
                  name: "Door Status",
                  widget: const UnknownPage(),
                ),
                VWidget(
                  path: "/daily_progress",
                  name: "Daily Progress",
                  widget: const UnknownPage(),
                ),
                VWidget(
                  path: "/workout_tracking",
                  name: "Workout Tracker",
                  widget: const WorkoutTracker(),
                ),
                VWidget(
                  path: "/settings",
                  name: "Settings",
                  widget: const SettingsPage(),
                ),
                VWidget(
                  path: "/unknown",
                  name: "unknown",
                  widget: const UnknownPage(),
                )
              ]),
          VRouteRedirector(
              path: '*',
              redirectTo: '/unknown'
          ),
        ],
      ),
    );
  }
}