import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// ModalBottomSheet - 底部弹出层
class ModalBottomSheet {
  /// 显示底部弹出层
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isDismissible = true,
    bool enableDrag = true,
    Color? backgroundColor,
    bool showDragHandle = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: backgroundColor ?? context.colors.background,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDragHandle) const _DragHandle(),
              Flexible(child: builder(context)),
            ],
          ),
        );
      },
      backgroundColor: const Color(0x00000000), // 透明背景
      barrierColor: context.colors.scrim,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
    );
  }
}

/// 拖拽手柄
class _DragHandle extends StatelessWidget {
  const _DragHandle();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Container(
          width: 36,
          height: 6,
          decoration: BoxDecoration(
            color: context.colors.outline,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ),
    );
  }
}

/// 显示底部弹出层的辅助函数
Future<T?> showModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  Color? barrierColor,
  bool isScrollControlled = false,
  bool isDismissible = true,
  bool enableDrag = true,
}) {
  return Navigator.of(context).push<T>(
    _ModalBottomSheetRoute<T>(
      builder: builder,
      backgroundColor: backgroundColor,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
    ),
  );
}

class _ModalBottomSheetRoute<T> extends PageRoute<T> {
  final WidgetBuilder builder;
  final Color? backgroundColor;
  final Color? _barrierColor;
  final bool isScrollControlled;
  final bool isDismissible;
  final bool enableDrag;

  _ModalBottomSheetRoute({
    required this.builder,
    this.backgroundColor,
    Color? barrierColor,
    this.isScrollControlled = false,
    this.isDismissible = true,
    this.enableDrag = true,
  }) : _barrierColor = barrierColor;

  @override
  Color? get barrierColor => _barrierColor ?? const Color(0x80000000);

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  bool get barrierDismissible => isDismissible;

  @override
  bool get maintainState => true;

  @override
  bool get opaque => false;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 300);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return GestureDetector(
      onTap: isDismissible ? () => Navigator.of(context).pop() : null,
      child: Container(
        color: const Color(0x00000000),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: GestureDetector(
            onTap: () {}, // 阻止点击事件传播
            child: builder(context),
          ),
        ),
      ),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        ),
      ),
      child: child,
    );
  }
}
