import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:shubham_app/api/api_data.dart';
import 'package:shubham_app/model/models.dart';
import 'package:shubham_app/utils/utils.dart';

class AuthProvider with ChangeNotifier {
  final ApiData _api;
  AuthProvider({ApiData? api}) : _api = api ?? ApiData();
  VerifyOtpModel? verifyResponse;
  VerifyOtpModel? sendOtpResponse;

  String? error;
  SignUpModel? response;
  SignUpData? user;
  SignInModel? loginResponse;
  SignInData? loginUser;

  void clearError() {
    error = null;
    notifyListeners();
  }

  Future<bool> signUp(Map<String, dynamic> data) async {
    error = null;
    if (!await checkInternetConnectivity()) {
      error = Strings.noInternetConnection.tr();
      showSnackBar(error!);
      return false;
    }
    try {
      final payload = Map<String, dynamic>.from(data);
      print("signUp map --> $payload");

      final res = await _api.signUp(payload);
      response = res;
      if (res!.success == true) {
        user = res.data;
        error = null;
        if (kDebugMode) {
          print("otp ${user?.otp}");
        }
        return true;
      } else {
        error = res.message ?? Strings.registrationFailed.tr();
        showSnackBar(error);
        return false;
      }
    } catch (e) {
      error = e.toString();
      return false;
    }
  }

  Future<bool> signIn(Map<String, dynamic> data) async {
    error = null;
    if (!await checkInternetConnectivity()) {
      error = Strings.noInternetConnection.tr();
      showSnackBar(error!);
      return false;
    }
    try {
      final payload = Map<String, dynamic>.from(data);

      final res = await _api.signIn(payload);
      loginResponse = res;
      if (res!.success == true) {
        loginUser = res.data;
        error = null;
        sharedPreferences.setString(Keys.user, jsonEncode(loginUser!.toJson()));
        sharedPreferences.setString(Keys.token, loginUser!.token!);

        print("Login user data ${sharedPreferences.getString(Keys.user)}");

        if (kDebugMode) {
        }
        return true;
      } else {
        error = res.message ?? Strings.registrationFailed.tr();
        showSnackBar(error);
        return false;
      }
    } catch (e) {
      error = e.toString();
      return false;
    }
  }

  Future<bool> verifyOtp({
    required Map<String, dynamic> map
  }) async {
    error = null;
    if (!await checkInternetConnectivity()) {
      error = Strings.noInternetConnection.tr();
      showSnackBar(error!);
      return false;
    }
    try {
      final res = await _api.verifyOtp(map);
      if (res == null) {
        error =Strings.noResponseFromServer.tr();
        return false;
      }
      verifyResponse = res;

      if (res.success == true) {
        return true;
      } else {
        error = res.message ??Strings.otpVerificationFailed.tr();
        return false;
      }
    } catch (e) {
      error = e.toString();
      return false;
    }
  }

  Future<bool> sendOtp(String mobileNo) async {
    error = null;
    if (!await checkInternetConnectivity()) {
      error = Strings.noInternetConnection.tr();
      showSnackBar(error!);
      return false;
    }
    try {
      final res = await _api.sendOtp(mobileNo);
      if (res == null) { error = Strings.noResponseFromServer.tr(); return false; }
      sendOtpResponse = res;
      if (res.success == true) {
        print("otp ${sendOtpResponse!.data!.otp}");
        showSnackBar(sendOtpResponse!.data!.otp);
        return true;
      } else {
        error = res.message ??Strings.failedToResendOtp.tr();
        return false;
      }
    } catch (e) {
      error = e.toString();
      return false;
    }
  }

}


