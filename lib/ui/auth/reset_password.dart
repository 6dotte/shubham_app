import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  TextEditingController newPassController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey();

  FocusNode newPassFN = FocusNode();
  FocusNode confirmPassFN = FocusNode();

  bool isObscureTextNew = true;
  bool isObscureTextConfirm = true;

  @override
  void dispose() {
    newPassController.dispose();
    confirmPassController.dispose();
    newPassFN.dispose();
    confirmPassFN.dispose();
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
                              Strings.resetPass.tr(),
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
                        child: Center(child: Image.asset(Assets.pngResetPassword)),
                      ),
                      newPasswordWidget(),
                      const SizedBox(
                        height: 12,
                      ),
                      confirmPasswordWidget(),

                    ],
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                AppButton(
                  text: Strings.done.tr(),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      /// navigate to login
                      navigationService.clearStackAndShow(Routes.signIn);
                    } else {
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }


  Widget newPasswordWidget() {
    return AppTextFieldWidget(
      controller: newPassController,
      focusNode: newPassFN,
      cursorColor: Palette.accentColor,
      textInputAction: TextInputAction.done,
      isObscureText: isObscureTextNew,
      labelText: Strings.password.tr(),
      suffixIcon: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            isObscureTextNew = !isObscureTextNew;
          });
        },
        child: isObscureTextNew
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
  Widget confirmPasswordWidget() {
    return AppTextFieldWidget(
      controller: confirmPassController,
      focusNode: confirmPassFN,
      cursorColor: Palette.accentColor,
      textInputAction: TextInputAction.done,
      isObscureText: isObscureTextConfirm,
      labelText: Strings.confirmPassword.tr(),
      suffixIcon: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            isObscureTextConfirm = !isObscureTextConfirm;
          });
        },
        child: isObscureTextConfirm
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
      validator: (value) => Validator.validateConfirmPassword(value ?? '',newPassController.text),
      onFieldSubmitted: (value) {},
    );
  }
}
