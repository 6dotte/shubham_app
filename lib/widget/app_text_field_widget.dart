import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shubham_app/utils/utils.dart';

class AppTextFieldWidget extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final TextStyle? style;
  final Color? cursorColor;
  final TextInputAction? textInputAction;
  final bool? isObscureText;
  final bool? autofocus;
  final bool? readOnly;
  final EdgeInsets? contentPadding;
  final String? hintText;
  final String? labelText;
  final int? maxLines;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Function(String)? onTextChanged;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final List<TextInputFormatter>? inputFormatters;

  const AppTextFieldWidget({
    super.key,
    required this.controller,
    this.focusNode,
    this.autofocus,
    this.style,
    this.cursorColor,
    this.textInputAction,
    this.isObscureText,
    this.contentPadding,
    this.hintText,
    this.readOnly,
    this.labelStyle,
    this.maxLines,
    this.labelText,
    this.hintStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.onTextChanged,
    this.validator,
    this.keyboardType,
    this.onFieldSubmitted,this.inputFormatters,

  });

  @override
  State<AppTextFieldWidget> createState() => _AppTextFieldWidgetState();
}

class _AppTextFieldWidgetState extends State<AppTextFieldWidget> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: widget.readOnly?? false,
      controller: widget.controller,
      focusNode: widget.focusNode,
      autofocus: widget.autofocus ?? false,
      maxLines:widget.maxLines ?? 1 ,
        keyboardType:widget.keyboardType,
      style: widget.style ??
          Styles.textStyle(
              color: widget.readOnly== true ? Colors.black26 :Colors.black, fontSize: 15, fontFamily: regular),
      cursorColor: widget.cursorColor ?? Palette.accentColor,
      textInputAction: widget.textInputAction ?? TextInputAction.next,
      inputFormatters: widget.inputFormatters,
      obscureText: widget.isObscureText ?? false,
      onChanged: widget.onTextChanged,
      validator: widget.validator,
      onFieldSubmitted: widget.onFieldSubmitted,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(

        contentPadding: widget.contentPadding ?? const EdgeInsets.all(12),
        hintText: widget.hintText,
        hintStyle:  widget.hintStyle ??
            Styles.textStyle(
                color: Colors.black.withOpacity(.53),
                fontSize: 15.0,
                fontFamily: regular),
        labelText: widget.labelText,
        labelStyle: widget.labelStyle ??
            Styles.textStyle(
                color: widget.readOnly== true ? Colors.black26 : Colors.black.withOpacity(.53),
                fontSize: 15.0,
                fontFamily: regular),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: widget.prefixIcon,
        ),
        prefixIconConstraints: const BoxConstraints(minHeight: 0, minWidth: 0),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 10.0),
          child: widget.suffixIcon,
        ),
        suffixIconConstraints: const BoxConstraints(minHeight: 0, minWidth: 0),
        border: OutlineInputBorder(
            borderSide:  BorderSide(color: widget.readOnly== true ? Colors.black26 : Colors.black),
            borderRadius: BorderRadius.circular(13)),
        errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(13)),
        focusedBorder: OutlineInputBorder(
            borderSide:  BorderSide(color: widget.readOnly== true ? Colors.black26 : Colors.black),
            borderRadius: BorderRadius.circular(13)),
        focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(13)),
        enabledBorder: OutlineInputBorder(
            borderSide:  BorderSide(color: widget.readOnly== true ? Colors.black26 : Colors.black),
            borderRadius: BorderRadius.circular(13)),
        disabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white),
            borderRadius: BorderRadius.circular(13)),
        errorStyle: Styles.textStyle(
            color: Colors.red, fontSize: 14, fontFamily: regular),
        errorMaxLines: 3,
      ),
    );
  }
}
