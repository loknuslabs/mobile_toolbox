import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import '../view/pages/home_page.dart';
import '../view/pages/in_development_page.dart';
import '../view/pages/qr_code_page.dart';
import '../view/pages/settings_page.dart';
import '../view/pages/streaming_services_page.dart';
import '../view/pages/vigenere_page.dart';
import '../view/pages/workout_track.dart';

final logger = Logger();

class AppRouter {
  static final GoRouter _router = GoRouter(
    initialLocation: "/home",
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: '/',
        name: "Home",
        builder: (context, state) => HomePage(),
      ),
      GoRoute(
        path: '/qr_codes',
        name: "QR Codes",
        builder: (context, state) => QRCodePage(),
      ),
      GoRoute(
        path: '/streaming_data',
        name: "Streaming Data",
        builder: (context, state) => StreamingServicesPage(),
      ),
      GoRoute(
        path: '/vigenere',
        name: "Vigenere",
        builder: (context, state) => VigenerePage(),
      ),
      GoRoute(
        path: '/server',
        name: "Server Health",
        builder: (context, state) => UnknownPage(),
      ),
      GoRoute(
        path: '/car_locator',
        name: "Car Locator",
        builder: (context, state) => UnknownPage(),
      ),
      GoRoute(
        path: '/door_status',
        name: "Door Status",
        builder: (context, state) => UnknownPage(),
      ),
      GoRoute(
        path: '/daily progress',
        name: "Daily Progress",
        builder: (context, state) => UnknownPage(),
      ),
      GoRoute(
        path: '/workout_tracking',
        name: "Workout Tracker",
        builder: (context, state) => WorkoutTracker(),
      ),
      GoRoute(
        path: '/settings',
        name: "Settings",
        builder: (context, state) => SettingsPage(),
      ),
    ],
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        body: Center(child: Text(state.error.toString())),
      ),
    ),
  );

  GoRouter get router => _router;
}