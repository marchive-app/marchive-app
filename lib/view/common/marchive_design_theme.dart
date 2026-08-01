import 'package:flutter/material.dart';

extension MarchiveColorScheme on ColorScheme {
  static Color get g900 => const Color(0xff191919);

  static Color get g800 => const Color(0xff2d2f34);

  static Color get g600 => const Color(0xff63666b);

  static Color get g500 => const Color(0xff85898E);

  static Color get g400 => const Color(0xff9FA4A9);

  static Color get g300 => const Color(0xffCACDD2);

  static Color get g200 => const Color(0xffE9EBED);

  static Color get g150 => const Color(0xffF1F2F7);

  static Color get g100 => const Color(0xffF9F9F9);

  static Color get g0 => const Color(0xFFFFFFFF);
}

extension MarchiveTextTheme on TextTheme {
  static const defaultFontFamily = "Pretendard";

  static double _getFontHeight(double fontSize, double height) =>
      (height / fontSize);

  static double _getLetterSpace(double fontSize, double percentageValue) =>
      (fontSize * percentageValue / 100);

  static TextStyle _getStyle({
    required double fontSize,
    required double lineHeight,
    required Color color,
    FontWeight fontWeight = FontWeight.normal,
    TextAlign textAlign = TextAlign.left,
    double letterSpacing = -5,
  }) {
    return TextStyle(
      fontFamily: defaultFontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: _getFontHeight(fontSize, lineHeight),
      letterSpacing: _getLetterSpace(fontSize, letterSpacing),
      color: color,
      leadingDistribution: TextLeadingDistribution.even,
    );
  }

  static TextStyle get b10 => _getStyle(
    fontSize: 10,
    lineHeight: 15,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b12 => _getStyle(
    fontSize: 12,
    lineHeight: 18,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b14 => _getStyle(
    fontSize: 14,
    lineHeight: 21,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b16 => _getStyle(
    fontSize: 16,
    lineHeight: 24,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b20 => _getStyle(
    fontSize: 20,
    lineHeight: 30,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b24 => _getStyle(
    fontSize: 24,
    lineHeight: 36,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b28 => _getStyle(
    fontSize: 28,
    lineHeight: 42,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b32 => _getStyle(
    fontSize: 32,
    lineHeight: 48,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get b36 => _getStyle(
    fontSize: 36,
    lineHeight: 54,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get h12 => _getStyle(
    fontSize: 12,
    lineHeight: 18,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get h14 => _getStyle(
    fontSize: 14,
    lineHeight: 21,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get h16 => _getStyle(
    fontSize: 16,
    lineHeight: 24,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get h20 => _getStyle(
    fontSize: 20,
    lineHeight: 30,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get h30 => _getStyle(
    fontSize: 30,
    lineHeight: 45,
    color: MarchiveColorScheme.g800,
    fontWeight: FontWeight.w500,
  );
}
