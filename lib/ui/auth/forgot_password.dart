import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  TextEditingController mobileController = TextEditingController();
  FocusNode mobileFN = FocusNode();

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
                      const SizedBox(
                        height: 25,
                      ),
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
                              Strings.forgetPassword.tr(),
                              fontSize: 25,
                              fontFamily: semiBold,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0, bottom: 16),
                        child: Center(
                            child: Image.asset(Assets.pngForgotPassword)),
                      ),
                      const Align(
                          alignment: Alignment.centerLeft,
                          child: Texts(
                            Strings.enterOTPSendToYourMobileNumber,
                            fontSize: 16,
                            fontFamily: medium,
                          )),
                      const SizedBox(
                        height: 18,
                      ),
                      mobileNumber(),
                      const SizedBox(
                        height: 12,
                      ),
                    ],
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                AppButton(
                  text: Strings.otpVerification.tr(),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // navigationService.navigateTo(Routes.otpVerification,
                      //     arguments: OTPVerificationArguments(
                      //         isForm: Strings.forgetPassword.tr()));
                    } else {
                      print("Form is invalid");
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget mobileNumber() {
    return AppTextFieldWidget(
      controller: mobileController,
      focusNode: mobileFN,
      textInputAction: TextInputAction.done,
      labelText: Strings.mobileNumber.tr(),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ],
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },
      validator: (value) => Validator.validateMobile(value),
      onFieldSubmitted: (value) {},
    );
  }
}
