import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart'; // NEW
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart';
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
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  FocusNode nameFN = FocusNode();
  FocusNode emailFN = FocusNode();
  final FocusNode cityFN = FocusNode();
  final FocusNode stateFN = FocusNode();
  final FocusNode pinCodeFN = FocusNode();
  final FocusNode addressFN = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final sp = context.read<SettingProvider>();
      final ok = await sp.syncProfile(); // GET
      final p = sp.profile;
      if (ok && p != null) {
        nameController.text    = p.fullName ?? "";
        emailController.text   = p.email ?? "";
        mobileController.text  = p.mobileNo ?? "";
        addressController.text = p.address ?? "";
        cityController.text    = p.city ?? "";
        stateController.text   = p.state ?? "";
        pinCodeController.text = p.pinCode ?? "";
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    final sp = context.watch<SettingProvider>();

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
                      mobileNumber(),                      const SizedBox(height: 15),

                      address(),
                      const SizedBox(height: 15),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(child: city()),
                          const SizedBox(width: 10),
                          Expanded(child: state()),
                        ],
                      ),
                      const SizedBox(height: 15),
                      pinCode(),
                      const SizedBox(height: 15),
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
                      onPressed: sp.busy ? null : _onSavePressed,   // <- pass a void callback

                      // onPressed: () {
                      //   if (_formKey.currentState!.validate()) {}
                      // },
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
      readOnly: true, // unchanged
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

  void _onSavePressed() {
    if (!_formKey.currentState!.validate()) return;
    _saveProfile(); // fire-and-await inside
  }

  Future<void> _saveProfile() async {
    final sp = context.read<SettingProvider>();

    final payload = {
      "full_name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "address": addressController.text.trim(),
      "city": cityController.text.trim(),
      "state": stateController.text.trim(),
      "pin_code": pinCodeController.text.trim(),
    };

    final ok = await sp.syncProfile(payload: payload);
    if (ok) {
      navigationService.back();
    } else {
    }
  }

}
