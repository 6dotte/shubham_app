import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart';
import 'package:shubham_app/widget/widget.dart';

import '../../utils/utils.dart';

class SendInquiry extends StatefulWidget {
  final int productId;
  const SendInquiry({super.key,required this.productId});

  @override
  State<SendInquiry> createState() => _SendInquiryState();
}

class _SendInquiryState extends State<SendInquiry> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController productController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController requirementController = TextEditingController();

  FocusNode nameFN = FocusNode();
  FocusNode emailFN = FocusNode();
  FocusNode mobileFN = FocusNode();
  FocusNode productFN = FocusNode();
  FocusNode quantityFN = FocusNode();
  FocusNode requirementFN = FocusNode();

  @override
  void initState() {
    productController.text = widget.productId.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        title:
            Texts(Strings.sendInquiry.tr(), fontSize: 32, fontFamily: semiBold),
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            navigationService.back();
          },
          child: Padding(
            padding: EdgeInsets.only(left: appPadding, top: 8.0, bottom: 8.0),
            child: Image.asset(
              Assets.pngBack,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(Assets.pngSendInquiryBg), fit: BoxFit.cover)),
        child: Padding(
          padding: EdgeInsets.all(appPadding),
          child: Column(
            children: [
              Form(
                key:  _formKey,
                child: Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        fullName(),
                        const SizedBox(height: 15),
                        email(),
                        const SizedBox(height: 15),
                        mobileNumber(),
                        const SizedBox(height: 15),
                        Row( crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: product()),
                            const SizedBox(width: 8),
                            Expanded(child: quantity()),
                          ],
                        ),
                        const SizedBox(height: 15),
                        requirementDetails()
                      ],
                    ),
                  ),
                ),
              ),
              if (MediaQuery.of(context).viewInsets.bottom == 0)
              // inside SendInquiry.build()
                Consumer<HomeProvider>(
                  builder: (context, home, _) {
                    return AppButton(
                      text:Strings.done.tr(),
                      onPressed: home.inquirySending
                          ? null
                          : () async {
                        if (!_formKey.currentState!.validate()) return;

                        final ok = await context.read<HomeProvider>().sendInquiry(
                          customerName: nameController.text.trim(),
                          customerEmail: emailController.text.trim(),
                          customerMobile: mobileController.text.trim(),
                          productId: int.tryParse(productController.text) ?? widget.productId,
                          quantity: int.tryParse(quantityController.text.trim()) ?? 0,
                          description: requirementController.text.trim(),
                        );

                        final hp = context.read<HomeProvider>();
                        if (ok) {
                          showSnackBar(hp.inquiryMessage ?? "Inquiry sent");
                          navigationService.clearStackAndShow(Routes.homeScreen);
                        } else {
                          showSnackBar(hp.inquiryError ?? "Failed to send inquiry");
                        }
                      },
                    );
                  },
                ),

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
          Validator.validateFullName(value, Strings.fullNameIsRequire.tr()),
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

  Widget product() {
    return AppTextFieldWidget(
      controller: productController,
      focusNode: productFN,
      readOnly: true,
      textInputAction: TextInputAction.next,
      labelText: Strings.product.tr(),
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },
      validator: (value) =>
          Validator.validateFullName(value, Strings.productIsRequired.tr()),
      onFieldSubmitted: (value) {},
    );
  }

  Widget quantity() {
    return AppTextFieldWidget(
      controller: quantityController,
      focusNode: quantityFN,
      textInputAction: TextInputAction.next,
      labelText: Strings.quantity.tr(),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ],
      onTextChanged: (value) {
        if (_formKey.currentState != null) {
          _formKey.currentState!.validate();
        }
      },
      validator: (value) =>
          Validator.validateFullName(value, Strings.quantityIsRequired.tr()),
      onFieldSubmitted: (value) {},
    );
  }

  Widget requirementDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextFieldWidget(
          controller: requirementController,
          focusNode: requirementFN,
          textInputAction: TextInputAction.newline,
          labelText: Strings.requirementHint.tr(),
          maxLines: 5,
          onTextChanged: (value) {
            if (_formKey.currentState != null) {
              _formKey.currentState!.validate();
            }
          },
          validator: (value) => Validator.validateFullName(
              value, Strings.requirementIsRequired.tr()),
        ),
        const SizedBox(height: 25),
        Texts(
          Strings.requirementNote.tr(),
          fontSize: 12,
          color: Colors.grey,
        ),
      ],
    );
  }
}
