import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shubham_app/api/api_data.dart';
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
final ApiData apiData = ApiData();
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

bool _isLoaderShowing = false;

void showLoader(BuildContext context, {bool dismissible = false}) {
  if (_isLoaderShowing) return;
  _isLoaderShowing = true;

  showDialog(
    context: context,
    barrierDismissible: dismissible,
    barrierColor: Colors.black.withOpacity(0.35),
    builder: (_) => WillPopScope(
      onWillPop: () async => dismissible,
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    ),
  ).then((_) => _isLoaderShowing = false);
}

void hideLoader(BuildContext context) {
  if (_isLoaderShowing) {
    Navigator.of(context, rootNavigator: true).pop();
    _isLoaderShowing = false;
  }
}

Future<bool> checkInternetConnectivity() async {
  final connectivity = await Connectivity().checkConnectivity();
  if (connectivity == ConnectivityResult.none) {
    return false;
  }
  return true;
}

Future<String> getDeviceId() async {
  final deviceInfo = DeviceInfoPlugin();

  if (Platform.isAndroid) {
    final androidInfo = await deviceInfo.androidInfo;
    // In device_info_plus v10+, use `id` instead of `androidId`
    print("androidInfo ${androidInfo.id}");
    return androidInfo.id ?? "unknown";
  } else if (Platform.isIOS) {
    final iosInfo = await deviceInfo.iosInfo;
    // `identifierForVendor` is unique per app install, but may reset if app is reinstalled
    return iosInfo.identifierForVendor ?? "unknown";
  }

  return "unsupported-platform";
}