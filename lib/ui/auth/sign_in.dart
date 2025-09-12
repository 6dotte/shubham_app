import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/auth_provider/auth_provider.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey();

  FocusNode mobileFN = FocusNode();
  FocusNode passwordFN = FocusNode();

  bool isObscureText = true;

  @override
  void dispose() {
    mobileController.dispose();
    passwordController.dispose();
    mobileFN.dispose();
    passwordFN.dispose();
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
                      const SizedBox(
                        height: 25,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Texts(
                          Strings.login.tr(),
                          fontSize: 25,
                          fontFamily: semiBold,
                        ),
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0, bottom: 16),
                        child: Center(child: Image.asset(Assets.pngLoginImage)),
                      ),
                      mobileNumber(),
                      const SizedBox(
                        height: 12,
                      ),
                      // passwordWidget(),
                      // const SizedBox(
                      //   height: 12,
                      // ),
                      // GestureDetector(
                      //   behavior: HitTestBehavior.opaque,
                      //   onTap: () {
                      //     navigationService.navigateTo(Routes.forgotPassword);
                      //   },
                      //   child: Align(
                      //       alignment: Alignment.centerRight,
                      //       child: Texts(
                      //         Strings.forgetPassword.tr(),
                      //         fontSize: 15,
                      //         fontFamily: semiBold,
                      //       )),
                      // ),
                    ],
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                AppButton(
                  text: Strings.login.tr(),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final ok = await context
                          .read<AuthProvider>()
                          .sendOtp(mobileController.text);
                      if (ok) {
                        navigationService.navigateTo(
                          Routes.otpVerification,
                          arguments: OTPVerificationArguments(mobileNumber: mobileController.text),
                        );
                      }
                    } else {
                      print("Form is invalid");
                    }
                  },
                ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                const SizedBox(
                  height: 8,
                ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                RichText(
                  text: TextSpan(
                    text: Strings.doNotHaveAnAccount.tr(),
                    style: const TextStyle(
                        fontSize: 15, fontFamily: regular, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                        text: " ${Strings.signUp.tr()}",
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            navigationService.replaceWith(Routes.signUp);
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
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },
      validator: (value) => Validator.validateMobile(value),
      onFieldSubmitted: (value) {},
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
        onTap: () {
          setState(() {
            isObscureText = !isObscureText;
          });
        },
        child: isObscureText
            ? const SvgImage(Assets.svgInvisibleEye,
                height: 18, width: 18, fit: BoxFit.cover)
            : const SvgImage(Assets.svgVisibleEye,
                height: 22, width: 22, fit: BoxFit.cover),
      ),
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },
      validator: (value) => Validator.validatePassword(value ?? ''),
      onFieldSubmitted: (value) {},
    );
  }
}
