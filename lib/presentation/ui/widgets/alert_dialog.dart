import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';
import 'button.dart';
import 'text.dart';

/// AlertDialog组件
class AlertDialog extends StatelessWidget {
  final String? title;
  final String? content;
  final Widget? titleWidget;
  final Widget? contentWidget;
  final List<AlertDialogAction>? actions;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;

  const AlertDialog({
    super.key,
    this.title,
    this.content,
    this.titleWidget,
    this.contentWidget,
    this.actions,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectivePadding = padding ?? const EdgeInsets.all(24);
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(16);
    final effectiveBackgroundColor = backgroundColor ?? context.colors.surface;

    return Center(
      child: Container(
        constraints: const BoxConstraints(
          minWidth: 280,
          maxWidth: 400,
        ),
        decoration: BoxDecoration(
          color: effectiveBackgroundColor,
          borderRadius: effectiveBorderRadius,
          boxShadow: [
            BoxShadow(
              color: context.colors.elevation.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title
            if (title != null || titleWidget != null)
              Padding(
                padding: effectivePadding.resolve(TextDirection.ltr),
                child: titleWidget ??
                    Text(
                      title!,
                      style: context.typography.h3,
                    ),
              ),

            // Content
            if (content != null || contentWidget != null)
              Padding(
                padding: EdgeInsets.only(
                  left: effectivePadding.resolve(TextDirection.ltr).left,
                  right: effectivePadding.resolve(TextDirection.ltr).right,
                  top: (title != null || titleWidget != null) ? 12 : effectivePadding.resolve(TextDirection.ltr).top,
                  bottom: effectivePadding.resolve(TextDirection.ltr).bottom,
                ),
                child: contentWidget ??
                    Text(
                      content!,
                      style: context.typography.body2.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
              ),

            // Actions
            if (actions != null && actions!.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(
                  left: effectivePadding.resolve(TextDirection.ltr).left,
                  right: effectivePadding.resolve(TextDirection.ltr).right,
                  bottom: effectivePadding.resolve(TextDirection.ltr).bottom,
                  top: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    for (int i = 0; i < actions!.length; i++) ...[
                      if (i > 0) const SizedBox(width: 12),
                      actions![i],
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// 显示对话框
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: context.colors.scrim,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, animation, secondaryAnimation) {
        // 使用原始的 context，而不是 pageBuilder 提供的新 context
        // 这样 dialog 可以访问到 AppTheme
        return builder(context);
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.95, end: 1.0).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
            ),
            child: child,
          ),
        );
      },
    );
  }
}

/// AlertDialog 操作按钮
class AlertDialogAction extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final bool isPrimary;

  const AlertDialogAction({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primaryGhost,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Button(
      text: text,
      variant: isPrimary ? ButtonVariant.primary : variant,
      size: ButtonSize.small,
      onPressed: onPressed,
    );
  }
}
