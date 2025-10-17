import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';
import 'text.dart';

/// TopBar - 顶部栏基础组件
class TopBar extends StatelessWidget {
  final Widget? leading;
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double height;

  const TopBar({
    super.key,
    this.leading,
    this.title,
    this.titleWidget,
    this.actions,
    this.backgroundColor,
    this.height = 56.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.surface,
        boxShadow: [
          BoxShadow(
            color: context.colors.elevation.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 16),
          ],
          Expanded(
            child: titleWidget ??
                (title != null
                    ? Text(
                        title!,
                        style: context.typography.h3,
                      )
                    : const SizedBox.shrink()),
          ),
          if (actions != null)
            ...actions!.map((action) => Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: action,
                )),
        ],
      ),
    );
  }
}

/// CenteredTopBar - 居中标题的顶部栏
class CenteredTopBar extends StatelessWidget {
  final Widget? leading;
  final String title;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double height;

  const CenteredTopBar({
    super.key,
    this.leading,
    required this.title,
    this.actions,
    this.backgroundColor,
    this.height = 56.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.surface,
        boxShadow: [
          BoxShadow(
            color: context.colors.elevation.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Title (centered)
          Text(
            title,
            style: context.typography.h3,
          ),
          // Leading and actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (leading != null) leading! else const SizedBox(width: 40),
              if (actions != null)
                Row(
                  children: actions!
                      .map((action) => Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: action,
                          ))
                      .toList(),
                )
              else
                const SizedBox(width: 40),
            ],
          ),
        ],
      ),
    );
  }
}

/// ActionTopBar - 带操作的顶部栏
class ActionTopBar extends StatelessWidget {
  final Widget? leading;
  final String? title;
  final Widget? action;
  final Color? backgroundColor;
  final double height;

  const ActionTopBar({
    super.key,
    this.leading,
    this.title,
    this.action,
    this.backgroundColor,
    this.height = 56.0,
  });

  @override
  Widget build(BuildContext context) {
    return TopBar(
      leading: leading,
      title: title,
      actions: action != null ? [action!] : null,
      backgroundColor: backgroundColor,
      height: height,
    );
  }
}
