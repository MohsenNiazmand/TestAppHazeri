import 'package:flutter/material.dart';
import 'package:test_app/core/constants/colors.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    visualDensity: VisualDensity.adaptivePlatformDensity,
    brightness: Brightness.light,
    primaryColor: cPrimary,
    highlightColor: Colors.transparent,
    scaffoldBackgroundColor: cWhite,
    hintColor: cTextHint,
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: cPrimary),
    dividerColor: cBorder,
    scrollbarTheme:
        const ScrollbarThemeData(thumbColor: WidgetStatePropertyAll(cGrey)),
  );
}
