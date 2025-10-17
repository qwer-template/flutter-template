import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';
import 'text.dart';

/// Tab项数据
class TabItem {
  final String label;
  final Widget? icon;

  const TabItem({
    required this.label,
    this.icon,
  });
}

/// Tabs组件
class Tabs extends StatelessWidget {
  final List<TabItem> tabs;
  final int selectedIndex;
  final ValueChanged<int>? onTabSelected;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;
  final Color? indicatorColor;
  final double height;

  const Tabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    this.onTabSelected,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
    this.indicatorColor,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = backgroundColor ?? context.colors.surface;
    final effectiveSelectedColor = selectedColor ?? context.colors.primary;
    final effectiveUnselectedColor = unselectedColor ?? context.colors.textSecondary;
    final effectiveIndicatorColor = indicatorColor ?? context.colors.primary;

    return Container(
      color: effectiveBackgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Tab内容行
          SizedBox(
            height: height,
            child: Row(
              children: tabs.asMap().entries.map((entry) {
                final index = entry.key;
                final tab = entry.value;
                final isSelected = selectedIndex == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => onTabSelected?.call(index),
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (tab.icon != null) ...[
                            tab.icon!,
                            const SizedBox(width: 8),
                          ],
                          Text(
                            tab.label,
                            style: context.typography.body2.copyWith(
                              color: isSelected
                                  ? effectiveSelectedColor
                                  : effectiveUnselectedColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // 指示器行
          SizedBox(
            height: 2,
            child: Row(
              children: tabs.asMap().entries.map((entry) {
                final index = entry.key;
                final isSelected = selectedIndex == index;

                return Expanded(
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? effectiveIndicatorColor
                          : const Color(0x00000000),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(2),
                        topRight: Radius.circular(2),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
