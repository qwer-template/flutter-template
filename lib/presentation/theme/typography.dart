import 'package:flutter/widgets.dart';

@immutable
class AppTypography {
  final TextStyle h1;
  final TextStyle h2;
  final TextStyle h3;
  final TextStyle h4;
  final TextStyle body1;
  final TextStyle body2;
  final TextStyle body3;
  final TextStyle label1;
  final TextStyle label2;
  final TextStyle label3;
  final TextStyle button;
  final TextStyle input;

  const AppTypography({
    required this.h1,
    required this.h2,
    required this.h3,
    required this.h4,
    required this.body1,
    required this.body2,
    required this.body3,
    required this.label1,
    required this.label2,
    required this.label3,
    required this.button,
    required this.input,
  });

  AppTypography copyWith({
    TextStyle? h1,
    TextStyle? h2,
    TextStyle? h3,
    TextStyle? h4,
    TextStyle? body1,
    TextStyle? body2,
    TextStyle? body3,
    TextStyle? label1,
    TextStyle? label2,
    TextStyle? label3,
    TextStyle? button,
    TextStyle? input,
  }) {
    return AppTypography(
      h1: h1 ?? this.h1,
      h2: h2 ?? this.h2,
      h3: h3 ?? this.h3,
      h4: h4 ?? this.h4,
      body1: body1 ?? this.body1,
      body2: body2 ?? this.body2,
      body3: body3 ?? this.body3,
      label1: label1 ?? this.label1,
      label2: label2 ?? this.label2,
      label3: label3 ?? this.label3,
      button: button ?? this.button,
      input: input ?? this.input,
    );
  }

  AppTypography applyFontFamily(String fontFamily) {
    return copyWith(
      h1: h1.copyWith(fontFamily: fontFamily),
      h2: h2.copyWith(fontFamily: fontFamily),
      h3: h3.copyWith(fontFamily: fontFamily),
      h4: h4.copyWith(fontFamily: fontFamily),
      body1: body1.copyWith(fontFamily: fontFamily),
      body2: body2.copyWith(fontFamily: fontFamily),
      body3: body3.copyWith(fontFamily: fontFamily),
      label1: label1.copyWith(fontFamily: fontFamily),
      label2: label2.copyWith(fontFamily: fontFamily),
      label3: label3.copyWith(fontFamily: fontFamily),
      button: button.copyWith(fontFamily: fontFamily),
      input: input.copyWith(fontFamily: fontFamily),
    );
  }
}

const defaultTypography = AppTypography(
  h1: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 24,
    height: 1.33, // 32/24
    letterSpacing: 0,
  ),
  h2: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 20,
    height: 1.4, // 28/20
    letterSpacing: 0,
  ),
  h3: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 16,
    height: 1.5, // 24/16
    letterSpacing: 0,
  ),
  h4: TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 1.5, // 24/16
    letterSpacing: 0,
  ),
  body1: TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 16,
    height: 1.5, // 24/16
    letterSpacing: 0,
  ),
  body2: TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 14,
    height: 1.43, // 20/14
    letterSpacing: 0.15,
  ),
  body3: TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 12,
    height: 1.33, // 16/12
    letterSpacing: 0.15,
  ),
  label1: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 1.43, // 20/14
    letterSpacing: 0.1,
  ),
  label2: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 1.33, // 16/12
    letterSpacing: 0.5,
  ),
  label3: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 10,
    height: 1.2, // 12/10
    letterSpacing: 0.5,
  ),
  button: TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 1.43, // 20/14
    letterSpacing: 1,
  ),
  input: TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 16,
    height: 1.5, // 24/16
    letterSpacing: 0,
  ),
);

AppTypography provideTypography({String? fontFamily}) {
  if (fontFamily != null) {
    return defaultTypography.applyFontFamily(fontFamily);
  }
  return defaultTypography;
}
