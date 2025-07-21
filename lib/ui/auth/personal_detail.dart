import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class PersonalDetail extends StatefulWidget {
  const PersonalDetail({super.key});

  @override
  State<PersonalDetail> createState() => _PersonalDetailState();
}

class _PersonalDetailState extends State<PersonalDetail> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  TextEditingController nameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  FocusNode nameFN = FocusNode();
  FocusNode addressFN = FocusNode();
  FocusNode emailFN = FocusNode();

  double? latitude;
  double? longitude;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    Position? position = await AppUtils.getCurrentLocation();

    if (position != null) {
      setState(() {
        latitude = position.latitude;
        longitude = position.longitude;
      });
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Form(
          key: _formKey,
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.pngLanguageBg),
                fit: BoxFit.cover,
              ),
            ),
            padding: EdgeInsets.all(appPadding),
            child: Column(
                        children: [
                          Expanded(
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
                      Strings.personalDetail.tr(),
                      fontSize: 25,
                      fontFamily: semiBold,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              fullName(),
              const SizedBox(height: 20),
              email(),
              const SizedBox(height: 20),
              address(),
            ],
                            ),
                          ),
                          if (MediaQuery.of(context).viewInsets.bottom == 0)
                            AppButton(
            text: Strings.done.tr(),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                /// navigate to home screen
                navigationService.clearStackAndShow(Routes.homeScreen);
              } else {
              }
            },
                            ),
                        ],
            ),
          ),
        ));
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

  Widget address() {
    return AppTextFieldWidget(
      controller: addressController,
      focusNode: addressFN,
      textInputAction: TextInputAction.done,
      labelText: Strings.currentAddress.tr(),
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },      validator: (value) =>
          Validator.validateFullName(value, Strings.addressIsRequire),

      onFieldSubmitted: (value) {},
    );
  }
}
