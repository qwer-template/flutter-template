import 'package:flutter/widgets.dart';
import 'package:qwer_template/presentation/theme/colors.dart';
import '../../theme/theme.dart';

/// RadioButton组件
class RadioButton<T> extends StatefulWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final bool enabled;

  const RadioButton({
    super.key,
    required this.value,
    required this.groupValue,
    this.onChanged,
    this.enabled = true,
  });

  @override
  State<RadioButton<T>> createState() => _RadioButtonState<T>();
}

class _RadioButtonState<T> extends State<RadioButton<T>>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    if (widget.value == widget.groupValue) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(RadioButton<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == widget.groupValue) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSelected = widget.value == widget.groupValue;

    return GestureDetector(
      onTap: widget.enabled && widget.onChanged != null
          ? () => widget.onChanged!(widget.value)
          : null,
      child: Semantics(
        checked: isSelected,
        inMutuallyExclusiveGroup: true,
        enabled: widget.enabled,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(20, 20),
                painter: _RadioButtonPainter(
                  isSelected: isSelected,
                  selectProgress: _animation.value,
                  enabled: widget.enabled,
                  colors: context.colors,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _RadioButtonPainter extends CustomPainter {
  final bool isSelected;
  final double selectProgress;
  final bool enabled;
  final AppColors colors;

  _RadioButtonPainter({
    required this.isSelected,
    required this.selectProgress,
    required this.enabled,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 绘制外圆边框
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = enabled
          ? (isSelected ? colors.primary : colors.primary)
          : colors.disabled;

    canvas.drawCircle(center, radius, borderPaint);

    // 绘制选中的内圆
    if (selectProgress > 0) {
      final fillPaint = Paint()
        ..style = PaintingStyle.fill
        ..color = (enabled ? colors.primary : colors.disabled)
            .withOpacity(selectProgress);

      final innerRadius = radius * 0.5 * selectProgress;
      canvas.drawCircle(center, innerRadius, fillPaint);
    }
  }

  @override
  bool shouldRepaint(_RadioButtonPainter oldDelegate) {
    return oldDelegate.isSelected != isSelected ||
        oldDelegate.selectProgress != selectProgress ||
        oldDelegate.enabled != enabled;
  }
}
