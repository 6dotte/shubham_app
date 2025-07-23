import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shubham_app/di/locator.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';
import 'package:stacked_services/stacked_services.dart';

// const String regular = "poppins_regular";
// const String semiBold = "poppins_semiBold";
// const String bold = "poppins_bold";
// const String medium = "poppins_medium";
const String regular = "roboto_regular";
const String semiBold = "roboto_semiBold";
const String bold = "roboto_bold";
const String medium = "roboto_medium";

double screenHeight = 0.0;
double screenWidth = 0.0;

late SharedPreferences sharedPreferences;
NavigationService navigationService = locator<NavigationService>();
GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

double appPadding = 25;

Future<void> showSnackBar([String? msg, BuildContext? context, Color? color]) async {
  ScaffoldMessenger.of(context ?? StackedService.navigatorKey!.currentContext!).showSnackBar(
    SnackBar(
      backgroundColor: color,
      content: Texts(msg ?? Strings.somethingWentWrongMsg, color: Colors.white),
      duration: const Duration(milliseconds: 1500),
    ),
  );
}
