// setting_provider.dart
import 'package:flutter/material.dart';
import 'package:shubham_app/utils/global.dart';
import 'package:shubham_app/model/models.dart';
import 'package:shubham_app/utils/utils.dart';

class SettingProvider with ChangeNotifier {
  bool busy = false;
  String? error;
  ProfileData? profile;

  // ONE method: if payload == null => load; else => update then refresh cache
  Future<bool> syncProfile({Map<String, dynamic>? payload}) async {
    busy = true;
    error = null;
    notifyListeners();

    try {
      final res = await apiData.profile(body: payload);
      if (res?.success == true) {
        profile = res!.data;
        return true;
      } else {
        error = res?.message ?? 'Request failed';
        return false;
      }
    } catch (_) {
      error = 'Something went wrong';
      return false;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  Future<bool> logout() async {
    try {
      final res = await apiData.logOut();
      if (res?.success == true) {
        // clear local storage
       await sharedPreferences.remove(Keys.token);
       await sharedPreferences.remove(Keys.user);
        return true;
      } else {
        error = res?.message ?? 'Logout failed';
        return false;
      }
    } catch (_) {
      error = 'Something went wrong';
      return false;
    }
  }

}
