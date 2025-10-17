import 'package:flutter/widgets.dart';
import 'colors.dart';
import 'typography.dart';

class AppTheme extends InheritedWidget {
  final AppColors colors;
  final AppTypography typography;
  final Brightness brightness;

  const AppTheme({
    super.key,
    required this.colors,
    required this.typography,
    required this.brightness,
    required super.child,
  });

  static AppTheme of(BuildContext context) {
    final AppTheme? result = context.dependOnInheritedWidgetOfExactType<AppTheme>();
    assert(result != null, 'No AppTheme found in context');
    return result!;
  }

  static AppColors colorsOf(BuildContext context) {
    return of(context).colors;
  }

  static AppTypography typographyOf(BuildContext context) {
    return of(context).typography;
  }

  @override
  bool updateShouldNotify(AppTheme oldWidget) {
    return colors != oldWidget.colors ||
        typography != oldWidget.typography ||
        brightness != oldWidget.brightness;
  }
}

class AppThemeData extends StatelessWidget {
  final Brightness? brightness;
  final AppColors? colors;
  final AppTypography? typography;
  final Widget child;

  const AppThemeData({
    super.key,
    this.brightness,
    this.colors,
    this.typography,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBrightness = brightness ?? MediaQuery.platformBrightnessOf(context);
    final isDark = effectiveBrightness == Brightness.dark;

    final effectiveColors = colors ?? (isDark ? darkColors : lightColors);
    final effectiveTypography = typography ?? provideTypography();

    return AppTheme(
      colors: effectiveColors,
      typography: effectiveTypography,
      brightness: effectiveBrightness,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: DefaultTextStyle(
          style: effectiveTypography.body1.copyWith(
            color: effectiveColors.text,
          ),
          child: child,
        ),
      ),
    );
  }
}

// Extension for convenient access
extension AppThemeExtension on BuildContext {
  AppColors get colors => AppTheme.colorsOf(this);
  AppTypography get typography => AppTheme.typographyOf(this);

  Color contentColorFor(Color backgroundColor) {
    return colors.contentColorFor(backgroundColor);
  }
}
