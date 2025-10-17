import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';
import 'text.dart';

/// 图标位置
enum IconPosition {
  start,
  end,
}

/// 按钮样式变体
enum ButtonVariant {
  primary,
  primaryOutlined,
  primaryElevated,
  primaryGhost,
  secondary,
  secondaryOutlined,
  secondaryElevated,
  secondaryGhost,
  destructive,
  destructiveOutlined,
  destructiveElevated,
  destructiveGhost,
  ghost,
}

/// 按钮尺寸
enum ButtonSize {
  defaultSize, // h-9 (36dp), px-4 (16dp), py-2 (8dp)
  small,       // h-8 (32dp), px-3 (12dp)
  large,       // h-10 (40dp), px-6 (24dp)
  icon,        // size-9 (36dp x 36dp) - 正方形图标按钮
}

/// 通用按钮组件
class Button extends StatelessWidget {
  final String? text;
  final Widget? icon;
  final IconPosition iconPosition;
  final bool enabled;
  final ButtonVariant variant;
  final ButtonSize size;
  final BorderRadius? borderRadius;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? padding;
  final Widget? child;

  const Button({
    super.key,
    this.text,
    this.icon,
    this.iconPosition = IconPosition.start,
    this.enabled = true,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.defaultSize,
    this.borderRadius,
    this.onPressed,
    this.padding,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    // 如果只有图标没有文本，自动使用 Icon 尺寸和 Ghost 样式
    final actualSize = (icon != null && text == null && child == null)
        ? ButtonSize.icon
        : size;

    final actualVariant = (icon != null && text == null && child == null && variant == ButtonVariant.primary)
        ? ButtonVariant.ghost
        : variant;

    final actualPadding = padding ?? _contentPaddingForSize(actualSize);
    final minSize = _minSizeForSize(actualSize);
    final actualBorderRadius = borderRadius ?? _borderRadiusForSize(actualSize);

    return _ButtonComponent(
      text: text,
      icon: icon,
      iconPosition: iconPosition,
      minWidth: minSize.width,
      minHeight: minSize.height,
      enabled: enabled,
      style: _buttonStyleFor(context, actualVariant, actualBorderRadius),
      onPressed: onPressed,
      contentPadding: actualPadding,
      child: child,
    );
  }

  EdgeInsetsGeometry _contentPaddingForSize(ButtonSize size) {
    switch (size) {
      case ButtonSize.defaultSize:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case ButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 4);
      case ButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 8);
      case ButtonSize.icon:
        return const EdgeInsets.all(8);
    }
  }

  ({double width, double height}) _minSizeForSize(ButtonSize size) {
    switch (size) {
      case ButtonSize.defaultSize:
        return (width: 0, height: 36);
      case ButtonSize.small:
        return (width: 0, height: 32);
      case ButtonSize.large:
        return (width: 0, height: 40);
      case ButtonSize.icon:
        return (width: 36, height: 36);
    }
  }

  BorderRadius _borderRadiusForSize(ButtonSize size) {
    switch (size) {
      case ButtonSize.defaultSize:
        return BorderRadius.circular(12);
      case ButtonSize.small:
      case ButtonSize.large:
      case ButtonSize.icon:
        return BorderRadius.circular(8);
    }
  }

  _ButtonStyle _buttonStyleFor(BuildContext context, ButtonVariant variant, BorderRadius borderRadius) {
    final colors = context.colors;

    switch (variant) {
      case ButtonVariant.primary:
        return _ButtonStyle(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.primary.withOpacity(0.4),
          disabledForegroundColor: colors.onPrimary.withOpacity(0.6),
          borderRadius: borderRadius,
        );
      case ButtonVariant.primaryOutlined:
        return _ButtonStyle(
          backgroundColor: colors.transparent,
          foregroundColor: colors.primary,
          borderColor: colors.primary,
          disabledBackgroundColor: colors.transparent,
          disabledForegroundColor: colors.primary.withOpacity(0.4),
          disabledBorderColor: colors.primary.withOpacity(0.3),
          borderRadius: borderRadius,
        );
      case ButtonVariant.primaryElevated:
        return _ButtonStyle(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.primary.withOpacity(0.4),
          disabledForegroundColor: colors.onPrimary.withOpacity(0.6),
          elevation: 2,
          borderRadius: borderRadius,
        );
      case ButtonVariant.primaryGhost:
        return _ButtonStyle(
          backgroundColor: colors.transparent,
          foregroundColor: colors.primary,
          disabledBackgroundColor: colors.transparent,
          disabledForegroundColor: colors.primary.withOpacity(0.4),
          borderRadius: borderRadius,
        );
      case ButtonVariant.secondary:
        return _ButtonStyle(
          backgroundColor: colors.secondary,
          foregroundColor: colors.onSecondary,
          disabledBackgroundColor: colors.secondary.withOpacity(0.4),
          disabledForegroundColor: colors.onSecondary.withOpacity(0.6),
          borderRadius: borderRadius,
        );
      case ButtonVariant.secondaryOutlined:
        return _ButtonStyle(
          backgroundColor: colors.transparent,
          foregroundColor: colors.secondary,
          borderColor: colors.secondary,
          disabledBackgroundColor: colors.transparent,
          disabledForegroundColor: colors.secondary.withOpacity(0.4),
          disabledBorderColor: colors.secondary.withOpacity(0.3),
          borderRadius: borderRadius,
        );
      case ButtonVariant.secondaryElevated:
        return _ButtonStyle(
          backgroundColor: colors.secondary,
          foregroundColor: colors.onSecondary,
          disabledBackgroundColor: colors.secondary.withOpacity(0.4),
          disabledForegroundColor: colors.onSecondary.withOpacity(0.6),
          elevation: 2,
          borderRadius: borderRadius,
        );
      case ButtonVariant.secondaryGhost:
        return _ButtonStyle(
          backgroundColor: colors.transparent,
          foregroundColor: colors.secondary,
          disabledBackgroundColor: colors.transparent,
          disabledForegroundColor: colors.secondary.withOpacity(0.4),
          borderRadius: borderRadius,
        );
      case ButtonVariant.destructive:
        return _ButtonStyle(
          backgroundColor: colors.error,
          foregroundColor: colors.onError,
          disabledBackgroundColor: colors.error.withOpacity(0.4),
          disabledForegroundColor: colors.onError.withOpacity(0.6),
          borderRadius: borderRadius,
        );
      case ButtonVariant.destructiveOutlined:
        return _ButtonStyle(
          backgroundColor: colors.transparent,
          foregroundColor: colors.error,
          borderColor: colors.error,
          disabledBackgroundColor: colors.transparent,
          disabledForegroundColor: colors.error.withOpacity(0.4),
          disabledBorderColor: colors.error.withOpacity(0.3),
          borderRadius: borderRadius,
        );
      case ButtonVariant.destructiveElevated:
        return _ButtonStyle(
          backgroundColor: colors.error,
          foregroundColor: colors.onError,
          disabledBackgroundColor: colors.error.withOpacity(0.4),
          disabledForegroundColor: colors.onError.withOpacity(0.6),
          elevation: 2,
          borderRadius: borderRadius,
        );
      case ButtonVariant.destructiveGhost:
        return _ButtonStyle(
          backgroundColor: colors.transparent,
          foregroundColor: colors.error,
          disabledBackgroundColor: colors.transparent,
          disabledForegroundColor: colors.error.withOpacity(0.4),
          borderRadius: borderRadius,
        );
      case ButtonVariant.ghost:
        return _ButtonStyle(
          backgroundColor: colors.transparent,
          foregroundColor: colors.text,
          disabledBackgroundColor: colors.transparent,
          disabledForegroundColor: colors.onDisabled,
          borderRadius: borderRadius,
        );
    }
  }
}

class _ButtonStyle {
  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;
  final Color disabledBackgroundColor;
  final Color disabledForegroundColor;
  final Color? disabledBorderColor;
  final double elevation;
  final BorderRadius borderRadius;

  const _ButtonStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    this.borderColor,
    required this.disabledBackgroundColor,
    required this.disabledForegroundColor,
    this.disabledBorderColor,
    this.elevation = 0,
    required this.borderRadius,
  });
}

class _ButtonComponent extends StatelessWidget {
  final String? text;
  final Widget? icon;
  final IconPosition iconPosition;
  final double minWidth;
  final double minHeight;
  final bool enabled;
  final _ButtonStyle style;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry contentPadding;
  final Widget? child;

  const _ButtonComponent({
    this.text,
    this.icon,
    required this.iconPosition,
    required this.minWidth,
    required this.minHeight,
    required this.enabled,
    required this.style,
    this.onPressed,
    required this.contentPadding,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = enabled ? style.backgroundColor : style.disabledBackgroundColor;
    final foregroundColor = enabled ? style.foregroundColor : style.disabledForegroundColor;
    final borderColor = enabled ? style.borderColor : style.disabledBorderColor;

    Widget buttonChild = Container(
      constraints: BoxConstraints(
        minWidth: minWidth,
        minHeight: minHeight,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: style.borderRadius,
        border: borderColor != null ? Border.all(color: borderColor, width: 1) : null,
        boxShadow: style.elevation > 0
            ? [
                BoxShadow(
                  color: context.colors.elevation.withOpacity(0.2),
                  blurRadius: style.elevation * 2,
                  offset: Offset(0, style.elevation),
                ),
              ]
            : null,
      ),
      child: Padding(
        padding: contentPadding,
        child: _DefaultButtonContent(
          text: text,
          icon: icon,
          iconPosition: iconPosition,
          foregroundColor: foregroundColor,
          child: child,
        ),
      ),
    );

    return GestureDetector(
      onTap: enabled ? onPressed : null,
      child: Semantics(
        button: true,
        enabled: enabled,
        child: buttonChild,
      ),
    );
  }
}

class _DefaultButtonContent extends StatelessWidget {
  final String? text;
  final Widget? icon;
  final IconPosition iconPosition;
  final Color foregroundColor;
  final Widget? child;

  const _DefaultButtonContent({
    this.text,
    this.icon,
    required this.iconPosition,
    required this.foregroundColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    // 优先使用自定义内容
    if (child != null) {
      return Center(child: child);
    }

    // 只有图标
    if (icon != null && (text == null || text!.isEmpty)) {
      return Center(child: icon);
    }

    // 只有文本
    if ((text != null && text!.isNotEmpty) && icon == null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          DefaultTextStyle(
            style: context.typography.button.copyWith(color: foregroundColor),
            textAlign: TextAlign.center,
            child: Text(text!),
          ),
        ],
      );
    }

    // 同时有图标和文本
    if (text != null && text!.isNotEmpty && icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconPosition == IconPosition.start) ...[
            icon!,
            const SizedBox(width: 8),
            DefaultTextStyle(
              style: context.typography.button.copyWith(color: foregroundColor),
              textAlign: TextAlign.center,
              child: Text(text!),
            ),
          ] else ...[
            DefaultTextStyle(
              style: context.typography.button.copyWith(color: foregroundColor),
              textAlign: TextAlign.center,
              child: Text(text!),
            ),
            const SizedBox(width: 8),
            icon!,
          ],
        ],
      );
    }

    return const SizedBox.shrink();
  }
}
