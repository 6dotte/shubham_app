import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/auth_provider/auth_provider.dart';
import 'package:shubham_app/widget/widget.dart';

import '../../utils/utils.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final GlobalKey<FormState> _formKey = GlobalKey();

  // Controllers
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();

  // Focus nodes
  final FocusNode mobileFN = FocusNode();
  final FocusNode passwordFN = FocusNode();
  final FocusNode nameFN = FocusNode();
  final FocusNode addressFN = FocusNode();
  final FocusNode emailFN = FocusNode();
  final FocusNode cityFN = FocusNode();
  final FocusNode stateFN = FocusNode();
  final FocusNode pinCodeFN = FocusNode();

  bool isObscureText = true;
  double? latitude;
  double? longitude;

  @override
  void initState() {
    _getCurrentLocation();
    getDeviceId();
    super.initState();
  }

  Future<void> _getCurrentLocation() async {
    final Position? position = await AppUtils.getCurrentLocation();
    if (position != null) {
      setState(() {
        latitude = position.latitude;
        longitude = position.longitude;
      });
    }
  }

  @override
  void dispose() {
    // Dispose controllers & focus nodes to avoid leaks
    mobileController.dispose();
    passwordController.dispose();
    nameController.dispose();
    addressController.dispose();
    emailController.dispose();
    cityController.dispose();
    stateController.dispose();
    pinCodeController.dispose();

    mobileFN.dispose();
    passwordFN.dispose();
    nameFN.dispose();
    addressFN.dispose();
    emailFN.dispose();
    cityFN.dispose();
    stateFN.dispose();
    pinCodeFN.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.all(appPadding),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 25),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Texts(
                          Strings.signUp.tr(),
                          fontSize: 25,
                          fontFamily: semiBold,
                        ),
                      ),
                      // const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0, bottom: 16),
                        child: Center(
                            child: Image.asset(
                          Assets.pngSignupImage,
                          height: 250,
                        )),
                      ),
                      mobileNumber(),
                      const SizedBox(height: 12),
                      fullName(),
                      const SizedBox(height: 12),
                      email(),
                      const SizedBox(height: 12),
                      address(),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(child: city()),
                          const SizedBox(width: 10),
                          Expanded(child: state()),
                        ],
                      ),
                      const SizedBox(height: 12),
                      pinCode(),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                AppButton(
                  text: Strings.signUp.tr(),
                  onPressed: () async {
                    final form = _formKey.currentState;
                    if (form == null || !form.validate()) return;

                    final auth = context.read<AuthProvider>();
                    String deviceType = Platform.isAndroid ? "android" : "ios";
                    String deviceId = await getDeviceId();
                    showLoader(context);
                    final ok = await auth.signUp({
                      "full_name": nameController.text.trim(),
                      "email": emailController.text.trim(),
                      "mobile_no": mobileController.text.trim(),
                      "address": addressController.text.trim(),
                      "city": cityController.text.trim(),
                      "state": stateController.text.trim(),
                      "pin_code": pinCodeController.text.trim(),
                      "latitude": (latitude ?? '').toString(),
                      "longitude": (longitude ?? '').toString(),
                      "device_id": deviceId,
                      "device_type": deviceType,
                      "fcm_token": 'fcmToken',
                      // "refer_code": "code",
                    });
                    hideLoader(context);
                    if (ok) {
                      navigationService.navigateTo(
                        Routes.otpVerification,
                        arguments: OTPVerificationArguments(user: auth.user),
                      );
                    }
                  },
                ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                const SizedBox(height: 8),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                RichText(
                  text: TextSpan(
                    text: Strings.doNotHaveAnAccount.tr(),
                    style: const TextStyle(
                      fontSize: 15,
                      fontFamily: regular,
                      color: Colors.black,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: " ${Strings.login.tr()}",
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            navigationService.replaceWith(Routes.signIn);
                          },
                        style: const TextStyle(
                          color: Palette.appButtonColor,
                          fontSize: 15,
                          fontFamily: regular,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── Widgets ─────────────────────────

  Widget mobileNumber() {
    return AppTextFieldWidget(
      controller: mobileController,
      focusNode: mobileFN,
      textInputAction: TextInputAction.next,
      labelText: Strings.mobileNumber.tr(),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ],
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) => Validator.validateMobile(value),
      onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(nameFN),
    );
  }

  Widget passwordWidget() {
    return AppTextFieldWidget(
      controller: passwordController,
      focusNode: passwordFN,
      cursorColor: Palette.accentColor,
      textInputAction: TextInputAction.done,
      isObscureText: isObscureText,
      labelText: Strings.password.tr(),
      suffixIcon: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => isObscureText = !isObscureText),
        child: isObscureText
            ? const SvgImage(Assets.svgInvisibleEye,
                height: 18, width: 18, fit: BoxFit.cover)
            : const SvgImage(Assets.svgVisibleEye,
                height: 22, width: 22, fit: BoxFit.cover),
      ),
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) => Validator.validatePassword(value ?? ''),
      onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
    );
  }

  Widget fullName() {
    return AppTextFieldWidget(
      controller: nameController,
      focusNode: nameFN,
      textInputAction: TextInputAction.next,
      labelText: Strings.fullName.tr(),
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) =>
          Validator.validateFullName(value, Strings.fullNameIsRequire.tr()),
      onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(emailFN),
    );
  }

  Widget email() {
    return AppTextFieldWidget(
      controller: emailController,
      focusNode: emailFN,
      cursorColor: Palette.accentColor,
      textInputAction: TextInputAction.next,
      labelText: Strings.emailAddress.tr(),
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) => Validator.validateEmail(value ?? ""),
      onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(addressFN),
    );
  }

  Widget address() {
    return AppTextFieldWidget(
      controller: addressController,
      focusNode: addressFN,
      textInputAction: TextInputAction.next,
      labelText: Strings.currentAddress.tr(),
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) =>
          Validator.validateFullName(value, Strings.addressIsRequire.tr()),
      onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(cityFN),
    );
  }

  Widget city() {
    return AppTextFieldWidget(
      controller: cityController,
      focusNode: cityFN,
      textInputAction: TextInputAction.next,
      labelText: Strings.city.tr(),
      // add key in your locale files if missing
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) =>
          Validator.validateFullName(value, Strings.cityIsRequire.tr()),
      onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(stateFN),
    );
  }

  Widget state() {
    return AppTextFieldWidget(
      controller: stateController,
      focusNode: stateFN,
      textInputAction: TextInputAction.next,
      labelText: Strings.state.tr(),
      // add key in your locale files if missing
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) =>
          Validator.validateFullName(value, Strings.stateIsRequire.tr()),
      onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(pinCodeFN),
    );
  }

  Widget pinCode() {
    return AppTextFieldWidget(
      controller: pinCodeController,
      focusNode: pinCodeFN,
      textInputAction: TextInputAction.done,
      labelText: Strings.pinCode.tr(),
      // add key in your locale files if missing
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(6),
      ],
      keyboardType: TextInputType.number,
      onTextChanged: (_) => _formKey.currentState?.validate(),
      validator: (value) {
        final v = (value ?? '').trim();
        if (v.isEmpty) return Strings.pinCodeIsRequire.tr();
        if (v.length != 6) return Strings.pinCodeMustBe6Digits.tr();
        return null;
      },
      onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
    );
  }

}
