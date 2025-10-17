import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';
import 'surface.dart';

/// Card组件 - 基础卡片
class Card extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool enabled;
  final BorderRadius? borderRadius;
  final double elevation;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final EdgeInsetsGeometry? padding;

  const Card({
    super.key,
    required this.child,
    this.onTap,
    this.enabled = true,
    this.borderRadius,
    this.elevation = 0,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(12);
    final effectiveBackgroundColor = backgroundColor ?? context.colors.surface;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Surface(
        elevation: elevation,
        borderRadius: effectiveBorderRadius,
        padding: padding ?? const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: enabled ? effectiveBackgroundColor : context.colors.disabled,
            borderRadius: effectiveBorderRadius,
            border: borderColor != null
                ? Border.all(
                    color: enabled ? borderColor! : context.colors.disabled,
                    width: borderWidth ?? 1,
                  )
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// ElevatedCard - 带阴影的卡片
class ElevatedCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool enabled;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;

  const ElevatedCard({
    super.key,
    required this.child,
    this.onTap,
    this.enabled = true,
    this.borderRadius,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      onTap: onTap,
      enabled: enabled,
      borderRadius: borderRadius,
      elevation: 2,
      backgroundColor: context.colors.background,
      padding: padding,
      child: child,
    );
  }
}

/// OutlinedCard - 带边框的卡片
class OutlinedCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool enabled;
  final BorderRadius? borderRadius;
  final Color? borderColor;
  final double? borderWidth;
  final EdgeInsetsGeometry? padding;

  const OutlinedCard({
    super.key,
    required this.child,
    this.onTap,
    this.enabled = true,
    this.borderRadius,
    this.borderColor,
    this.borderWidth,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      onTap: onTap,
      enabled: enabled,
      borderRadius: borderRadius,
      elevation: 0,
      backgroundColor: context.colors.background,
      borderColor: borderColor ?? context.colors.outline,
      borderWidth: borderWidth ?? 1,
      padding: padding,
      child: child,
    );
  }
}
