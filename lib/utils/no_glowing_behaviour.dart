import 'package:flutter/material.dart';

class NoGlowingBehavior extends ScrollBehavior {
  const NoGlowingBehavior();

  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
