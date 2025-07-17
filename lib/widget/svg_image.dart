import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgImage extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit fit;

  const SvgImage(this.imageUrl, {Key? key, this.height, this.width, this.color, this.fit = BoxFit.contain}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      imageUrl,
      color: color,
      width: width,
      height: height,
      fit: fit,
    );
  }
}
