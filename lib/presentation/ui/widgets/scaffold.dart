import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// Scaffold组件 - 页面框架
class Scaffold extends StatelessWidget {
  final Widget? appBar;
  final Widget body;
  final Widget? bottomBar;
  final Widget? floatingActionButton;
  final Color? backgroundColor;

  const Scaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomBar,
    this.floatingActionButton,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = backgroundColor ?? context.colors.background;

    return Container(
      color: effectiveBackgroundColor,
      child: Stack(
        children: [
          // 主体内容
          Column(
            children: [
              if (appBar != null) appBar!,
              Expanded(child: body),
              if (bottomBar != null) bottomBar!,
            ],
          ),

          // 浮动按钮
          if (floatingActionButton != null)
            Positioned(
              right: 16,
              bottom: (bottomBar != null ? 80 : 16),
              child: floatingActionButton!,
            ),
        ],
      ),
    );
  }
}
