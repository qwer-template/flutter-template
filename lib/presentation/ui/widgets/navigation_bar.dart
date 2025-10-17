import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';
import 'text.dart';

/// NavigationBar - 底部导航栏
class NavigationBar extends StatelessWidget {
  final List<NavigationBarItem> items;
  final int selectedIndex;
  final ValueChanged<int>? onDestinationSelected;
  final Color? backgroundColor;
  final double height;

  const NavigationBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    this.onDestinationSelected,
    this.backgroundColor,
    this.height = 80.0,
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
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isSelected = index == selectedIndex;

          return Expanded(
            child: GestureDetector(
              onTap: () => onDestinationSelected?.call(index),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (item.icon != null)
                      Container(
                        width: 24,
                        height: 24,
                        child: item.icon,
                      ),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      style: context.typography.label3.copyWith(
                        color: isSelected
                            ? context.colors.primary
                            : context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// NavigationBarItem - 导航栏项目
class NavigationBarItem {
  final String label;
  final Widget? icon;

  const NavigationBarItem({
    required this.label,
    this.icon,
  });
}
