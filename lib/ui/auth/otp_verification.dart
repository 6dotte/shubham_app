import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/model/models.dart';
import 'package:shubham_app/provider/auth_provider/auth_provider.dart';
import 'package:shubham_app/widget/widget.dart';
import '../../utils/utils.dart';
import 'package:flutter/gestures.dart';

class OtpVerification extends StatefulWidget {
  final SignUpData? user;
  final String? mobileNumber;

  const OtpVerification({super.key, this.user, this.mobileNumber});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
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
                        child: Row(
                          children: [
                            GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  navigationService.back();
                                },
                                child: Image.asset(Assets.pngBack)),
                            const SizedBox(
                              width: 12,
                            ),
                            Texts(
                              Strings.otpVerification.tr(),
                              fontSize: 25,
                              fontFamily: semiBold,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0, bottom: 16),
                        child: Center(child: Image.asset(Assets.pngSignupImage)),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(4, (index) => _otpField(index)),
                      ),
                      const SizedBox(height: 30),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: Strings.bySignUpYouAreAgreeToOur.tr(),
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: regular),
                          children: [
                            TextSpan(
                              text: Strings.termsAndCondition.tr(),
                              style: const TextStyle(
                                  color: Palette.appButtonColor,
                                  fontFamily: semiBold),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  // TODO: Navigate to Terms screen
                                },
                            ),
                            TextSpan(text: ' ${Strings.and.tr()} '),
                            TextSpan(
                              text: Strings.privacyPolicy.tr(),
                              style: const TextStyle(
                                  color: Palette.appButtonColor,
                                  fontFamily: semiBold),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  // TODO: Navigate to Privacy Policy screen
                                },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                AppButton(
                  text: Strings.verify.tr(),
                  onPressed: onVerifyPressed,
                ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                const SizedBox(
                  height: 8,
                ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                RichText(
                  text: TextSpan(
                    text: Strings.doNotReceiveTheOTP.tr(),
                    style: const TextStyle(
                        fontSize: 15, fontFamily: regular, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                        text: " ${Strings.resend.tr()}",
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            final mobile = widget.user?.mobileNo ?? "";
                            if (mobile.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content:
                                        Text(Strings.missingMobileNumber.tr())),
                              );
                              return;
                            }
                            final ok = await context
                                .read<AuthProvider>()
                                .sendOtp(mobile);
                            final prov = context.read<AuthProvider>();
                            if (ok) {
                              final msg = prov.sendOtpResponse?.message ??
                                  Strings.otpSent.tr();
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(content: Text(msg)));
                            } else {
                              final err =
                                  prov.error ?? Strings.failedToResendOtp.tr();
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(content: Text(err)));
                            }
                          },
                        style: const TextStyle(
                          color: Palette.appButtonColor,
                          fontSize: 15,
                          fontFamily: medium,
                        ),
                      ),
                    ],
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }

  Widget _otpField(int index) {
    return SizedBox(
      width: 60,
      height: 60,
      child: TextFormField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: Styles.textStyle(fontSize: 24, fontFamily: medium),
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(0),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.black),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.black),
          ),
        ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              if (index < 3) {
                FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
              } else {
                // Last field filled → close keyboard
                FocusScope.of(context).unfocus();
              }
            } else if (value.isEmpty && index > 0) {
              FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
            }
          }
      ),
    );
  }

  String get _enteredOtp => _controllers.map((c) => c.text).join();

  Future<void> onVerifyPressed() async {
    final otp = _enteredOtp;
    if (otp.length != 4) {
      showSnackBar(Strings.pleaseEnterThe4DigitOTP.tr());
      return;
    }      final auth = context.read<AuthProvider>();

    if (widget.user != null) {
      final mobile = widget.user?.mobileNo ?? "";
      if (mobile.isEmpty) {
        showSnackBar(Strings.missingMobileNumber.tr());
        return;
      }

      Map<String, dynamic> map = {
        "mobile_no": mobile,
        "otp": otp,
      };
      showLoader(context);
      final ok = await auth.verifyOtp(map: map);
      if (ok) {
        String deviceId = await getDeviceId();
        final ok = await auth.signIn({
          "mobile_no": mobile,
          "otp": otp,
          "device_id": deviceId,
          "device_type": Platform.isAndroid ? "android" : "ios",
          "fcm_token": "fcm"
        });
        hideLoader(context);
        if (ok) {
          navigationService.clearStackAndShow(Routes.homeScreen);
        }
      } else {
        final err = auth.error ?? Strings.otpVerificationFailed.tr();
        showSnackBar(err);
        hideLoader(context);
      }
    } else {
      final mobile = widget.mobileNumber ?? "";
      String deviceId = await getDeviceId();
      final ok = await auth.signIn({
        "mobile_no": mobile,
        "otp": otp,
        "device_id": deviceId,
        "device_type": Platform.isAndroid ? "android" : "ios",
        "fcm_token": "fcm"
      });
      hideLoader(context);
      if (ok) {
        navigationService.clearStackAndShow(Routes.homeScreen);
      }
    }
  }
}
