import 'package:flutter/material.dart';
import 'package:shubham_app/utils/utils.dart';

class Palette {
  static const accentColor = Color(0xFF111111);
  static const accentLight = Color(0xFFFFFEFF);
  static const white = Color(0xFFFFFFFF);
  static const appButtonColor = Color(0xFF009900);
  static const parrotColor = Color(0xFF00FF00);
  static const lightGreen = Color(0xFFE8F9E8);
  static const oliveGreen = Color(0xFF0D4D33);
  static const textGray = Color(0xFF757575);
  static const boxGray = Color(0xFF484848);

  /// MERCH PRODUCT DETAILS SCREEN END
  static ThemeData appTheme = ThemeData(
    appBarTheme: const AppBarTheme(
      color: white,
      toolbarHeight: 70,
      scrolledUnderElevation: 0.0,
    ),
    brightness: Brightness.light,
    primaryColor: accentColor,
    scaffoldBackgroundColor: white,
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: accentLight.withOpacity(0.8),
    ),
    // fontFamily: ,
    textTheme: TextTheme(
      bodyLarge: Styles.textStyle(),
    ),
  );
}
