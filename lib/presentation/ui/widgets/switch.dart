import 'package:flutter/widgets.dart';
import 'package:qwer_template/presentation/theme/colors.dart';
import '../../theme/theme.dart';

/// Switch组件
class Switch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool enabled;

  const Switch({
    super.key,
    required this.value,
    this.onChanged,
    this.enabled = true,
  });

  @override
  State<Switch> createState() => _SwitchState();
}

class _SwitchState extends State<Switch>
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

    if (widget.value) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(Switch oldWidget) {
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
    return GestureDetector(
      onTap: widget.enabled && widget.onChanged != null
          ? () => widget.onChanged!(!widget.value)
          : null,
      child: Semantics(
        toggled: widget.value,
        enabled: widget.enabled,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(44, 24),
                painter: _SwitchPainter(
                  value: widget.value,
                  position: _animation.value,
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

class _SwitchPainter extends CustomPainter {
  final bool value;
  final double position;
  final bool enabled;
  final AppColors colors;

  _SwitchPainter({
    required this.value,
    required this.position,
    required this.enabled,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final trackWidth = size.width;
    final trackHeight = size.height;
    final thumbRadius = trackHeight / 2 - 2;

    // 绘制轨道背景
    final trackPaint = Paint()..style = PaintingStyle.fill;

    final trackColor = enabled
        ? (value ? colors.primary : colors.outline)
        : colors.disabled;

    trackPaint.color = trackColor;

    final trackRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, trackWidth, trackHeight),
      Radius.circular(trackHeight / 2),
    );

    canvas.drawRRect(trackRect, trackPaint);

    // 绘制滑块
    final thumbPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = enabled ? colors.white : colors.onDisabled;

    final thumbX = thumbRadius + 2 + (trackWidth - thumbRadius * 2 - 4) * position;
    final thumbY = trackHeight / 2;

    canvas.drawCircle(
      Offset(thumbX, thumbY),
      thumbRadius,
      thumbPaint,
    );

    // 绘制滑块阴影
    final shadowPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = colors.elevation.withOpacity(0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    canvas.drawCircle(
      Offset(thumbX, thumbY + 1),
      thumbRadius,
      shadowPaint,
    );
  }

  @override
  bool shouldRepaint(_SwitchPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.position != position ||
        oldDelegate.enabled != enabled;
  }
}
