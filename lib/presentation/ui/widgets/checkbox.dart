import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// Checkbox组件
class Checkbox extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool enabled;
  final CheckboxColors? colors;

  const Checkbox({
    super.key,
    required this.value,
    this.onChanged,
    this.enabled = true,
    this.colors,
  });

  @override
  State<Checkbox> createState() => _CheckboxState();
}

class _CheckboxState extends State<Checkbox> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _checkAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _checkAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    if (widget.value) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(Checkbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      if (widget.value) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.colors ?? CheckboxColors.defaultColors(context);

    return GestureDetector(
      onTap: widget.enabled && widget.onChanged != null
          ? () => widget.onChanged!(!widget.value)
          : null,
      child: Semantics(
        checked: widget.value,
        enabled: widget.enabled,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: AnimatedBuilder(
            animation: _checkAnimation,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(20, 20),
                painter: _CheckboxPainter(
                  value: widget.value,
                  checkProgress: _checkAnimation.value,
                  enabled: widget.enabled,
                  colors: colors,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CheckboxPainter extends CustomPainter {
  final bool value;
  final double checkProgress;
  final bool enabled;
  final CheckboxColors colors;

  _CheckboxPainter({
    required this.value,
    required this.checkProgress,
    required this.enabled,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(4));

    // 绘制边框
    final borderColor = enabled
        ? (value ? colors.checkedBorderColor : colors.uncheckedBorderColor)
        : colors.disabledBorderColor;

    paint.color = borderColor;
    canvas.drawRRect(rrect, paint);

    // 绘制填充背景
    if (checkProgress > 0) {
      final bgColor = enabled
          ? colors.checkedBoxColor
          : colors.disabledCheckedBoxColor;

      paint.style = PaintingStyle.fill;
      paint.color = bgColor.withOpacity(checkProgress);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          rect.deflate(1),
          const Radius.circular(3),
        ),
        paint,
      );
    }

    // 绘制勾选标记
    if (checkProgress > 0) {
      final checkColor = enabled
          ? colors.checkedCheckmarkColor
          : colors.checkedCheckmarkColor;

      paint.style = PaintingStyle.stroke;
      paint.strokeWidth = 2.0;
      paint.strokeCap = StrokeCap.square;
      paint.color = checkColor.withOpacity(checkProgress);

      final checkPath = Path();
      final checkStartX = size.width * 0.2;
      final checkStartY = size.height * 0.5;
      final checkMidX = size.width * 0.4;
      final checkMidY = size.height * 0.7;
      final checkEndX = size.width * 0.8;
      final checkEndY = size.height * 0.3;

      checkPath.moveTo(checkStartX, checkStartY);
      checkPath.lineTo(checkMidX, checkMidY);
      checkPath.lineTo(checkEndX, checkEndY);

      canvas.drawPath(checkPath, paint);
    }
  }

  @override
  bool shouldRepaint(_CheckboxPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.checkProgress != checkProgress ||
        oldDelegate.enabled != enabled;
  }
}

/// Checkbox颜色配置
class CheckboxColors {
  final Color checkedCheckmarkColor;
  final Color uncheckedCheckmarkColor;
  final Color checkedBoxColor;
  final Color uncheckedBoxColor;
  final Color disabledCheckedBoxColor;
  final Color disabledUncheckedBoxColor;
  final Color checkedBorderColor;
  final Color uncheckedBorderColor;
  final Color disabledBorderColor;
  final Color disabledUncheckedBorderColor;

  const CheckboxColors({
    required this.checkedCheckmarkColor,
    required this.uncheckedCheckmarkColor,
    required this.checkedBoxColor,
    required this.uncheckedBoxColor,
    required this.disabledCheckedBoxColor,
    required this.disabledUncheckedBoxColor,
    required this.checkedBorderColor,
    required this.uncheckedBorderColor,
    required this.disabledBorderColor,
    required this.disabledUncheckedBorderColor,
  });

  static CheckboxColors defaultColors(BuildContext context) {
    final colors = context.colors;
    return CheckboxColors(
      checkedCheckmarkColor: colors.onPrimary,
      uncheckedCheckmarkColor: colors.transparent,
      checkedBoxColor: colors.primary,
      uncheckedBoxColor: colors.transparent,
      disabledCheckedBoxColor: colors.disabled,
      disabledUncheckedBoxColor: colors.transparent,
      checkedBorderColor: colors.primary,
      uncheckedBorderColor: colors.primary,
      disabledBorderColor: colors.disabled,
      disabledUncheckedBorderColor: colors.disabled,
    );
  }
}
