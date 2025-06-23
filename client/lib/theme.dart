import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const YELLOW = Color(0xffEFDA56);
const WHITE = Color(0xffFFFBF3);
const TURQUOISE = Color(0xff104040);
const BLUE = Color(0xff527575);
const BURGUNDY = Color(0xff652a26);
const RED = Color(0xffb81e11);
const DARK_BACKGROUND = Color(0xFF272727);
const LIGHT_GREY = Color(0xFFB0B0B0); // #B0B0B0

// New color constants
const DARK_GREY = Color(0xFF2A2A2A);
const MEDIUM_GREY = Color(0xFF808080);
const SUCCESS_GREEN = Color(0xFF4CAF50); // Material Design Green 500
const WARNING_ORANGE = Color(0xFFF57C00);
const DARK_TURQUOISE = Color(0xFF0A2A2A);

final ThemeData CUSTOM_DARK_THEME = ThemeData(
  useMaterial3: true,
  buttonTheme: const ButtonThemeData(buttonColor: WHITE),
  floatingActionButtonTheme:
  const FloatingActionButtonThemeData(backgroundColor: BURGUNDY),
  colorScheme: ColorScheme.fromSeed(
      seedColor: TURQUOISE,
      brightness: Brightness.dark,
      surface: DARK_BACKGROUND,
      onError: RED,
      secondary: BLUE),
  appBarTheme: const AppBarTheme(
    shadowColor: Colors.transparent,
    elevation: 5.0,
    centerTitle: true,
    backgroundColor: TURQUOISE,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20.0,
      fontWeight: FontWeight.normal,
    ),
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  ),
  drawerTheme: const DrawerThemeData(
    backgroundColor: DARK_BACKGROUND,
  ),
  sliderTheme: const SliderThemeData(
    activeTrackColor: BURGUNDY,
    inactiveTrackColor: BLUE,
  ),
  navigationRailTheme: const NavigationRailThemeData(
    backgroundColor: BURGUNDY,
    indicatorColor: DARK_BACKGROUND,
    selectedIconTheme: IconThemeData(color: YELLOW),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(backgroundColor: BURGUNDY)),
  scaffoldBackgroundColor: DARK_BACKGROUND,
);

final ThemeData CUSTOM_LIGHT_THEME = ThemeData(
  useMaterial3: true,
  buttonTheme: ButtonThemeData(buttonColor: WHITE),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: RED, foregroundColor: WHITE),
  colorScheme: ColorScheme.fromSeed(
    seedColor: TURQUOISE,
    brightness: Brightness.light,
  ),
  tabBarTheme: TabBarThemeData(
      indicatorColor: BLUE, labelColor: WHITE, unselectedLabelColor: BLUE),
  appBarTheme: const AppBarTheme(
    foregroundColor: WHITE,
    shadowColor: Colors.transparent,
    elevation: 5.0,
    centerTitle: true,
    color: TURQUOISE,
    titleTextStyle: TextStyle(
      color: WHITE,
      fontSize: 20.0,
      fontWeight: FontWeight.normal,
    ),
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  ),
  sliderTheme: SliderThemeData(activeTrackColor: RED, inactiveTrackColor: BLUE),
  navigationRailTheme: NavigationRailThemeData(backgroundColor: RED),
  elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
          backgroundColor: RED, foregroundColor: WHITE)),
);
