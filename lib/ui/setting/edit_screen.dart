import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';

import '../../widget/widget.dart';

class EditScreen extends StatefulWidget {
  const EditScreen({super.key});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();

  FocusNode nameFN = FocusNode();
  FocusNode emailFN = FocusNode();

  @override
  void initState() {
    mobileController.text = "1212121212";

    /// set profile data while call API
    super.initState();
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
        title: Texts(Strings.editProfile.tr(),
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
                      fullName(),
                      const SizedBox(height: 15),
                      email(),
                      const SizedBox(height: 15),
                      mobileNumber(),
                    ],
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0) Row(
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

  Widget fullName() {
    return AppTextFieldWidget(
      controller: nameController,
      focusNode: nameFN,
      textInputAction: TextInputAction.next,
      labelText: Strings.fullName.tr(),
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },
      validator: (value) =>
          Validator.validateFullName(value, Strings.fullNameIsRequire),
      onFieldSubmitted: (value) {},
    );
  }

  Widget email() {
    return AppTextFieldWidget(
      controller: emailController,
      focusNode: emailFN,
      cursorColor: Palette.accentColor,
      textInputAction: TextInputAction.next,
      labelText: Strings.emailAddress.tr(),
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },
      validator: (value) {
        return Validator.validateEmail(value ?? "");
      },
      onFieldSubmitted: (value) {},
    );
  }

  Widget mobileNumber() {
    return AppTextFieldWidget(
      readOnly: true,
      controller: mobileController,
      textInputAction: TextInputAction.next,
      labelText: Strings.mobileNumber.tr(),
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
