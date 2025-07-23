import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';

import '../../widget/widget.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  TextEditingController oldPassController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey();

  FocusNode oldPassFN = FocusNode();
  FocusNode newPassFN = FocusNode();
  FocusNode confirmPassFN = FocusNode();

  bool isObscureTextOld = true;
  bool isObscureTextNew = true;
  bool isObscureTextConfirm = true;

  @override
  void dispose() {
    newPassController.dispose();
    oldPassController.dispose();
    confirmPassController.dispose();
    oldPassFN.dispose();
    newPassFN.dispose();
    confirmPassFN.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            navigationService.back();
          },
          child: Padding(
            padding: EdgeInsets.only(left: appPadding, top: 8.0, bottom: 8.0),
            child: Image.asset(
              Assets.pngBack,
            ),
          ),
        ),
        title: Texts(Strings.security.tr(),
            fontSize: 32, fontFamily: semiBold, color: Colors.green),
      ),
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
                      oldPasswordWidget(),
                      const SizedBox(
                        height: 15,
                      ),
                      newPasswordWidget(),
                      const SizedBox(
                        height: 15,
                      ),
                      confirmPasswordWidget(),
                    ],
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        textSize: 18,
                        text: Strings.save.tr(),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {}
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: AppButton(
                        text: Strings.cancel.tr(),
                        borderColor: Palette.appButtonColor,
                        textColor: Palette.appButtonColor,
                        buttonColor: Colors.white,
                        textSize: 18,
                        onPressed: () {},
                      ),
                    ),
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }

  Widget oldPasswordWidget() {
    return AppTextFieldWidget(
      controller: oldPassController,
      focusNode: oldPassFN,
      cursorColor: Palette.accentColor,
      textInputAction: TextInputAction.next,
      isObscureText: isObscureTextOld,
      labelText: Strings.oldPassword.tr(),
      suffixIcon: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            isObscureTextOld = !isObscureTextOld;
          });
        },
        child: isObscureTextOld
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
      validator: (value) => Validator.validateFullName(
          value ?? '', Strings.oldPasswordIsRequired.tr()),
      onFieldSubmitted: (value) {},
    );
  }

  Widget newPasswordWidget() {
    return AppTextFieldWidget(
      controller: newPassController,
      focusNode: newPassFN,
      cursorColor: Palette.accentColor,
      textInputAction: TextInputAction.done,
      isObscureText: isObscureTextNew,
      labelText: Strings.newPassword.tr(),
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
      validator: (value) => Validator.validatePassword(value ?? '',
          emptyMessage: Strings.newPasswordIsRequired.tr(),
          lengthMessage: Strings.validationNewPassword.tr(),
          numberMessage: Strings.newPasswordContainNumber.tr(),
          specialMessage: Strings.newPasswordContainSpecialCharacter.tr()),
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
      validator: (value) => Validator.validateConfirmPassword(
          value ?? '', newPassController.text),
      onFieldSubmitted: (value) {},
    );
  }
}
