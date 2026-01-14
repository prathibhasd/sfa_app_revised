import 'package:flutter/material.dart';

class ResponsiveText {
  static double _getBaseSize(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    if (MediaQuery.of(context).size.width >= 600) {
      return orientation == Orientation.landscape ? 18.0 : 16.0;
    }
    return 14.0; // Default for non-tablet
  }

  static TextStyle heading(BuildContext context) {
    final baseSize = _getBaseSize(context);
    return TextStyle(fontSize: baseSize + 4, fontWeight: FontWeight.w700);
  }

  static TextStyle body(BuildContext context) {
    final baseSize = _getBaseSize(context);
    return TextStyle(fontSize: baseSize, fontWeight: FontWeight.w500);
  }

  static TextStyle button(BuildContext context) {
    final baseSize = _getBaseSize(context);
    return TextStyle(fontSize: baseSize + 2, fontWeight: FontWeight.w700);
  }
}
