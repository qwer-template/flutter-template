import 'package:flutter/widgets.dart';

// Gray colors
const black = Color(0xFF000000);
const gray900 = Color(0xFF282828);
const gray800 = Color(0xFF4b4b4b);
const gray700 = Color(0xFF5e5e5e);
const gray600 = Color(0xFF727272);
const gray500 = Color(0xFF868686);
const gray400 = Color(0xFFC7C7C7);
const gray300 = Color(0xFFDFDFDF);
const gray200 = Color(0xFFE2E2E2);
const gray100 = Color(0xFFF7F7F7);
const gray50 = Color(0xFFFFFFFF);
const white = Color(0xFFFFFFFF);

// Red colors
const red900 = Color(0xFF520810);
const red800 = Color(0xFF950f22);
const red700 = Color(0xFFbb032a);
const red600 = Color(0xFFde1135);
const red500 = Color(0xFFf83446);
const red400 = Color(0xFFfc7f79);
const red300 = Color(0xFFffb2ab);
const red200 = Color(0xFFffd2cd);
const red100 = Color(0xFFffe1de);
const red50 = Color(0xFFfff0ee);

// Blue colors
const blue900 = Color(0xFF276EF1);
const blue800 = Color(0xFF3F7EF2);
const blue700 = Color(0xFF578EF4);
const blue600 = Color(0xFF6F9EF5);
const blue500 = Color(0xFF87AEF7);
const blue400 = Color(0xFF9FBFF8);
const blue300 = Color(0xFFB7CEFA);
const blue200 = Color(0xFFCFDEFB);
const blue100 = Color(0xFFE7EEFD);
const blue50 = Color(0xFFFFFFFF);

// Green colors
const green950 = Color(0xFF0B4627);
const green900 = Color(0xFF16643B);
const green800 = Color(0xFF1A7544);
const green700 = Color(0xFF178C4E);
const green600 = Color(0xFF1DAF61);
const green500 = Color(0xFF1FC16B);
const green400 = Color(0xFF3EE089);
const green300 = Color(0xFF84EBB4);
const green200 = Color(0xFFC2F5DA);
const green100 = Color(0xFFD0FBE9);
const green50 = Color(0xFFE0FAEC);

@immutable
class AppColors {
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color tertiary;
  final Color onTertiary;
  final Color error;
  final Color onError;
  final Color success;
  final Color onSuccess;
  final Color disabled;
  final Color onDisabled;
  final Color surface;
  final Color onSurface;
  final Color background;
  final Color onBackground;
  final Color outline;
  final Color transparent;
  final Color white;
  final Color black;
  final Color text;
  final Color textSecondary;
  final Color textDisabled;
  final Color scrim;
  final Color elevation;

  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.tertiary,
    required this.onTertiary,
    required this.error,
    required this.onError,
    required this.success,
    required this.onSuccess,
    required this.disabled,
    required this.onDisabled,
    required this.surface,
    required this.onSurface,
    required this.background,
    required this.onBackground,
    required this.outline,
    this.transparent = const Color(0x00000000),
    this.white = const Color(0xFFFFFFFF),
    this.black = const Color(0xFF000000),
    required this.text,
    required this.textSecondary,
    required this.textDisabled,
    required this.scrim,
    required this.elevation,
  });

  Color contentColorFor(Color backgroundColor) {
    if (backgroundColor == primary) return onPrimary;
    if (backgroundColor == secondary) return onSecondary;
    if (backgroundColor == tertiary) return onTertiary;
    if (backgroundColor == surface) return onSurface;
    if (backgroundColor == error) return onError;
    if (backgroundColor == success) return onSuccess;
    if (backgroundColor == disabled) return onDisabled;
    if (backgroundColor == background) return onBackground;
    return const Color(0x00000000); // Unspecified
  }
}

const lightColors = AppColors(
  primary: Color(0xFFA4F524),
  onPrimary: black,
  secondary: gray400,
  onSecondary: black,
  tertiary: blue900,
  onTertiary: white,
  surface: white,
  onSurface: black,
  error: red600,
  onError: white,
  success: green600,
  onSuccess: white,
  disabled: gray100,
  onDisabled: gray500,
  background: gray50,
  onBackground: black,
  outline: gray300,
  transparent: Color(0x00000000),
  white: white,
  black: black,
  text: black,
  textSecondary: gray700,
  textDisabled: gray400,
  scrim: Color(0x52000000), // Black with 0.32 alpha
  elevation: gray700,
);

const darkColors = AppColors(
  primary: white,
  onPrimary: black,
  secondary: gray400,
  onSecondary: white,
  tertiary: blue300,
  onTertiary: black,
  surface: gray900,
  onSurface: white,
  error: red400,
  onError: black,
  success: green700,
  onSuccess: black,
  disabled: gray700,
  onDisabled: gray500,
  background: black,
  onBackground: white,
  outline: gray800,
  transparent: Color(0x00000000),
  white: white,
  black: black,
  text: white,
  textSecondary: gray300,
  textDisabled: gray600,
  scrim: Color(0xB8000000), // Black with 0.72 alpha
  elevation: gray200,
);
