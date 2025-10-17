import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';
import 'text.dart';

/// Chip组件 - 填充样式
class Chip extends StatelessWidget {
  final String? label;
  final Widget? child;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final VoidCallback? onPressed;
  final bool enabled;
  final bool selected;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const Chip({
    super.key,
    this.label,
    this.child,
    this.leadingIcon,
    this.trailingIcon,
    this.onPressed,
    this.enabled = true,
    this.selected = false,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return _ChipBase(
      label: label,
      child: child,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      onPressed: onPressed,
      enabled: enabled,
      selected: selected,
      padding: padding,
      borderRadius: borderRadius,
      variant: _ChipVariant.filled,
    );
  }
}

/// Chip组件 - 描边样式
class OutlinedChip extends StatelessWidget {
  final String? label;
  final Widget? child;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final VoidCallback? onPressed;
  final bool enabled;
  final bool selected;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const OutlinedChip({
    super.key,
    this.label,
    this.child,
    this.leadingIcon,
    this.trailingIcon,
    this.onPressed,
    this.enabled = true,
    this.selected = false,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return _ChipBase(
      label: label,
      child: child,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      onPressed: onPressed,
      enabled: enabled,
      selected: selected,
      padding: padding,
      borderRadius: borderRadius,
      variant: _ChipVariant.outlined,
    );
  }
}

/// Chip组件 - 带阴影样式
class ElevatedChip extends StatelessWidget {
  final String? label;
  final Widget? child;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final VoidCallback? onPressed;
  final bool enabled;
  final bool selected;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const ElevatedChip({
    super.key,
    this.label,
    this.child,
    this.leadingIcon,
    this.trailingIcon,
    this.onPressed,
    this.enabled = true,
    this.selected = false,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return _ChipBase(
      label: label,
      child: child,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      onPressed: onPressed,
      enabled: enabled,
      selected: selected,
      padding: padding,
      borderRadius: borderRadius,
      variant: _ChipVariant.elevated,
    );
  }
}

enum _ChipVariant {
  filled,
  outlined,
  elevated,
}

class _ChipBase extends StatelessWidget {
  final String? label;
  final Widget? child;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final VoidCallback? onPressed;
  final bool enabled;
  final bool selected;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final _ChipVariant variant;

  const _ChipBase({
    this.label,
    this.child,
    this.leadingIcon,
    this.trailingIcon,
    this.onPressed,
    required this.enabled,
    required this.selected,
    this.padding,
    this.borderRadius,
    required this.variant,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final effectivePadding = padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(12);

    // 根据变体和状态确定颜色
    Color backgroundColor;
    Color textColor;
    Color? borderColor;
    List<BoxShadow>? boxShadow;

    switch (variant) {
      case _ChipVariant.filled:
        if (!enabled) {
          backgroundColor = colors.disabled;
          textColor = colors.onDisabled;
          borderColor = null;
        } else if (selected) {
          backgroundColor = colors.primary;
          textColor = colors.onPrimary;
          borderColor = null;
        } else {
          backgroundColor = colors.surface;
          textColor = colors.onSurface;
          borderColor = null;
        }
        break;

      case _ChipVariant.outlined:
        if (!enabled) {
          backgroundColor = colors.transparent;
          textColor = colors.onDisabled;
          borderColor = colors.disabled;
        } else if (selected) {
          backgroundColor = colors.primary;
          textColor = colors.onPrimary;
          borderColor = colors.primary;
        } else {
          backgroundColor = colors.transparent;
          textColor = colors.primary;
          borderColor = colors.primary;
        }
        break;

      case _ChipVariant.elevated:
        if (!enabled) {
          backgroundColor = colors.disabled;
          textColor = colors.onDisabled;
          borderColor = null;
        } else if (selected) {
          backgroundColor = colors.primary;
          textColor = colors.onPrimary;
          borderColor = null;
        } else {
          backgroundColor = colors.surface;
          textColor = colors.onSurface;
          borderColor = null;
        }
        boxShadow = [
          BoxShadow(
            color: colors.elevation.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ];
        break;
    }

    Widget content;
    if (child != null) {
      content = child!;
    } else if (label != null) {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingIcon != null) ...[
            SizedBox(
              width: 16,
              height: 16,
              child: leadingIcon,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label!,
            style: context.typography.label3.copyWith(color: textColor),
          ),
          if (trailingIcon != null) ...[
            const SizedBox(width: 6),
            SizedBox(
              width: 16,
              height: 16,
              child: trailingIcon,
            ),
          ],
        ],
      );
    } else {
      content = const SizedBox.shrink();
    }

    Widget result = Container(
      padding: effectivePadding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: effectiveBorderRadius,
        border: borderColor != null ? Border.all(color: borderColor, width: 1) : null,
        boxShadow: boxShadow,
      ),
      child: content,
    );

    if (onPressed != null && enabled) {
      result = GestureDetector(
        onTap: onPressed,
        child: Semantics(
          button: true,
          enabled: enabled,
          child: result,
        ),
      );
    }

    return result;
  }
}
