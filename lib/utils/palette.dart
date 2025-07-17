import 'package:flutter/material.dart';
import 'package:shubham_app/utils/utils.dart';

class Palette {
  static const accentColor = Color(0xFF111111);
  static const accentLight = Color(0xFFFFFEFF);
  static const white = Color(0xFFFFFFFF);
  static const appButtonColor = Color(0xFF009900);

  /// MERCH PRODUCT DETAILS SCREEN END
  static ThemeData appTheme = ThemeData(
    appBarTheme: const AppBarTheme(
      color: white,
      toolbarHeight: 70,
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
