import 'package:flutter/material.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class AppButton extends StatelessWidget {
  final String text;
  final Color? textColor;
  final Color? buttonColor;
  final Color? borderColor;
  final double? width;
  final double? textSize;
  final Function()? onPressed;
  final IconData? icon;
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.textColor,
    this.textSize,
    this.width,
    this.buttonColor,
    this.borderColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width:width ?? double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
        border:borderColor!= null ? Border.all(color: borderColor!): null,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor:buttonColor?? Palette.appButtonColor,
          // padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Texts(
              text,
              color: textColor ?? Colors.white,
              fontFamily: regular,
              fontSize: textSize??23,
            ),
            if (icon != null) ...[
              const SizedBox(width: 8), // spacing between text and icon
              Icon(
                icon,
                color: Colors.white,
                size: 22,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
