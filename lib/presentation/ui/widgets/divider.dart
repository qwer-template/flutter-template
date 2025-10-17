import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// 水平分割线
class HorizontalDivider extends StatelessWidget {
  final double? thickness;
  final Color? color;
  final double? indent;
  final double? endIndent;

  const HorizontalDivider({
    super.key,
    this.thickness,
    this.color,
    this.indent,
    this.endIndent,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveThickness = thickness ?? 1.0;
    final effectiveColor = color ?? context.colors.outline;

    return Container(
      height: effectiveThickness,
      margin: EdgeInsets.only(
        left: indent ?? 0,
        right: endIndent ?? 0,
      ),
      color: effectiveColor,
    );
  }
}

/// 垂直分割线
class VerticalDivider extends StatelessWidget {
  final double? thickness;
  final Color? color;
  final double? indent;
  final double? endIndent;

  const VerticalDivider({
    super.key,
    this.thickness,
    this.color,
    this.indent,
    this.endIndent,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveThickness = thickness ?? 1.0;
    final effectiveColor = color ?? context.colors.outline;

    return Container(
      width: effectiveThickness,
      margin: EdgeInsets.only(
        top: indent ?? 0,
        bottom: endIndent ?? 0,
      ),
      color: effectiveColor,
    );
  }
}
