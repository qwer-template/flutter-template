import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// Surface组件 - 提供背景、边框、阴影等基础容器
class Surface extends StatelessWidget {
  final Widget child;
  final Color? color;
  final BorderRadius? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final double? elevation;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const Surface({
    super.key,
    required this.child,
    this.color,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.elevation,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? context.colors.surface;
    final effectiveBoxShadow = boxShadow ?? (elevation != null && elevation! > 0
        ? [
            BoxShadow(
              color: context.colors.elevation.withOpacity(0.2),
              blurRadius: elevation! * 2,
              offset: Offset(0, elevation!),
            ),
          ]
        : null);

    Widget result = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveColor,
        borderRadius: borderRadius,
        border: border,
        boxShadow: effectiveBoxShadow,
      ),
      child: child,
    );

    if (onTap != null) {
      result = GestureDetector(
        onTap: onTap,
        child: result,
      );
    }

    return result;
  }
}
