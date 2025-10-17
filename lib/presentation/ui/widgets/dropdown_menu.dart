import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';
import 'text.dart';
import 'divider.dart';

/// MenuItem - 菜单项
class MenuItem {
  final String id;
  final String text;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool enabled;
  final bool destructive;
  final bool showDivider;

  const MenuItem({
    required this.id,
    required this.text,
    this.leadingIcon,
    this.trailingIcon,
    this.enabled = true,
    this.destructive = false,
    this.showDivider = false,
  });
}

/// DropdownMenu - 下拉菜单（类似右上角三点菜单）
class DropdownMenu extends StatelessWidget {
  final bool expanded;
  final VoidCallback onDismissRequest;
  final List<MenuItem> items;
  final ValueChanged<MenuItem> onItemClick;
  final Offset? offset;
  final Alignment alignment;

  const DropdownMenu({
    super.key,
    required this.expanded,
    required this.onDismissRequest,
    required this.items,
    required this.onItemClick,
    this.offset,
    this.alignment = Alignment.topRight,
  });

  @override
  Widget build(BuildContext context) {
    if (!expanded) return const SizedBox.shrink();

    return Stack(
      children: [
        // 遮罩层
        Positioned.fill(
          child: GestureDetector(
            onTap: onDismissRequest,
            child: Container(
              color: const Color(0x00000000),
            ),
          ),
        ),
        // 菜单内容
        Positioned(
          top: offset?.dy ?? 0,
          right: offset?.dx ?? 0,
          child: Container(
            constraints: const BoxConstraints(
              minWidth: 120,
              maxWidth: 280,
            ),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: context.colors.outline.withOpacity(0.3),
                width: 0.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: context.colors.elevation.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  _MenuItemContent(
                    item: items[i],
                    onClick: () {
                      onItemClick(items[i]);
                      onDismissRequest();
                    },
                  ),
                  if (items[i].showDivider && i < items.length - 1)
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: HorizontalDivider(),
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// 菜单项内容
class _MenuItemContent extends StatelessWidget {
  final MenuItem item;
  final VoidCallback onClick;

  const _MenuItemContent({
    required this.item,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.enabled ? onClick : null,
      child: Container(
        constraints: const BoxConstraints(minHeight: 44),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  if (item.leadingIcon != null) ...[
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: item.leadingIcon,
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Text(
                      item.text,
                      style: context.typography.body1.copyWith(
                        color: item.destructive
                            ? context.colors.error
                            : (item.enabled
                                ? context.colors.text
                                : context.colors.textDisabled),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (item.trailingIcon != null)
              SizedBox(
                width: 14,
                height: 14,
                child: item.trailingIcon,
              ),
          ],
        ),
      ),
    );
  }
}

/// DropdownMenuBox - 带触发器的下拉菜单
class DropdownMenuBox extends StatefulWidget {
  final Widget Function(bool expanded, VoidCallback onClick) trigger;
  final List<MenuItem> items;
  final ValueChanged<MenuItem> onItemClick;
  final Offset? menuOffset;

  const DropdownMenuBox({
    super.key,
    required this.trigger,
    required this.items,
    required this.onItemClick,
    this.menuOffset,
  });

  @override
  State<DropdownMenuBox> createState() => _DropdownMenuBoxState();
}

class _DropdownMenuBoxState extends State<DropdownMenuBox> {
  bool _expanded = false;

  void _toggleMenu() {
    setState(() {
      _expanded = !_expanded;
    });
  }

  void _closeMenu() {
    setState(() {
      _expanded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.trigger(_expanded, _toggleMenu),
        if (_expanded)
          DropdownMenu(
            expanded: _expanded,
            onDismissRequest: _closeMenu,
            items: widget.items,
            onItemClick: (item) {
              widget.onItemClick(item);
              _closeMenu();
            },
            offset: widget.menuOffset,
          ),
      ],
    );
  }
}

/// MoreVertButton - 竖向三点菜单按钮
class MoreVertButton extends StatelessWidget {
  final VoidCallback onClick;
  final Color? color;

  const MoreVertButton({
    super.key,
    required this.onClick,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? context.colors.text;

    return GestureDetector(
      onTap: onClick,
      child: Container(
        width: 24,
        height: 24,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            3,
            (index) => Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                color: effectiveColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// MoreHorizButton - 横向三点菜单按钮
class MoreHorizButton extends StatelessWidget {
  final VoidCallback onClick;
  final Color? color;

  const MoreHorizButton({
    super.key,
    required this.onClick,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? context.colors.text;

    return GestureDetector(
      onTap: onClick,
      child: Container(
        width: 24,
        height: 24,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            3,
            (index) => Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                color: effectiveColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
