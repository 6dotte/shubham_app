import 'package:easy_localization/easy_localization.dart';
import 'package:shubham_app/utils/utils.dart';

class Validator {
  /// mobile number
  static String? validateMobile(String? value) {
    if (value == null || value.isEmpty) {
      return Strings.pleaseEnterMobileNumber.tr();
    } else if (!RegExp(r'^\d{10}$').hasMatch(value)) {
      return Strings.validationMobileNumber.tr();
    } else {
      return null;
    }
  }

  /// password
  static String? validatePassword(
    String value,
      {
    String? emptyMessage,
    String? lengthMessage,
    String? numberMessage,
    String? specialMessage,
  }) {
    String errorMsg = Strings.pleaseEnterPassword.tr();
    if (value == "") {
      return emptyMessage ?? errorMsg;
    }

    if (value != "") {
      if (value.length < 8) {
        errorMsg = lengthMessage?? Strings.validationPassword.tr();
        return errorMsg;
      }
      if (!RegExp(r'[0-9]').hasMatch(value)) {
        return numberMessage ?? Strings.passwordContainNumber.tr();
      }

      if (!RegExp(r'[!@#\$&*~%^()_+=|<>?{}\[\]\/\\\-]').hasMatch(value)) {
        return specialMessage ?? Strings.passwordContainSpecialCharacter.tr();
      }
      return null;
    }

    return errorMsg;
  }

  /// confirm password
  static String? validateConfirmPassword(
      String value, String originalPassword) {
    if (value.isEmpty) {
      return Strings.pleaseEnterConfirmPassword.tr();
    }

    if (value != originalPassword) {
      return Strings.confirmPasswordNotMatch.tr();
    }

    return null;
  }

  /// Name
  static String? validateFullName(String? value, String errorMessage) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage;
    }

    return null;
  }

  /// email
  static String? validateEmail(String value) {
    String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern);

    return value == ''
        ? Strings.emailIsRequired.tr()
        : !value.contains("\'")
            ? regex.hasMatch(value.trim())
                ? null
                : Strings.emailValidationMes.tr()
            : Strings.emailValidationMes.tr();
  }
}
