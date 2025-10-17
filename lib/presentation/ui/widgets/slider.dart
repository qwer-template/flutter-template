import 'package:flutter/widgets.dart' hide Slider;
import '../../theme/theme.dart';
import '../../theme/colors.dart';

/// Slider组件
class Slider extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;
  final bool enabled;
  final int? divisions;

  const Slider({
    super.key,
    required this.value,
    this.onChanged,
    this.onChangeEnd,
    this.min = 0.0,
    this.max = 1.0,
    this.enabled = true,
    this.divisions,
  });

  @override
  State<Slider> createState() => _SliderState();
}

class _SliderState extends State<Slider> {
  double? _draggingValue;

  double get _effectiveValue => _draggingValue ?? widget.value;

  void _handleDragUpdate(DragUpdateDetails details, BoxConstraints constraints) {
    if (!widget.enabled || widget.onChanged == null) return;

    final RenderBox box = context.findRenderObject() as RenderBox;
    final Offset localPosition = box.globalToLocal(details.globalPosition);
    final double fraction = (localPosition.dx / constraints.maxWidth).clamp(0.0, 1.0);

    double newValue = widget.min + (widget.max - widget.min) * fraction;

    // 处理步进
    if (widget.divisions != null) {
      final double stepSize = (widget.max - widget.min) / widget.divisions!;
      newValue = (newValue / stepSize).round() * stepSize;
    }

    setState(() {
      _draggingValue = newValue.clamp(widget.min, widget.max);
    });

    widget.onChanged?.call(_draggingValue!);
  }

  void _handleDragEnd(DragEndDetails details) {
    if (_draggingValue != null) {
      widget.onChangeEnd?.call(_draggingValue!);
      setState(() {
        _draggingValue = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onHorizontalDragUpdate: (details) => _handleDragUpdate(details, constraints),
          onHorizontalDragEnd: _handleDragEnd,
          onTapDown: (details) {
            if (!widget.enabled || widget.onChanged == null) return;

            final double fraction = (details.localPosition.dx / constraints.maxWidth).clamp(0.0, 1.0);
            double newValue = widget.min + (widget.max - widget.min) * fraction;

            if (widget.divisions != null) {
              final double stepSize = (widget.max - widget.min) / widget.divisions!;
              newValue = (newValue / stepSize).round() * stepSize;
            }

            widget.onChanged?.call(newValue.clamp(widget.min, widget.max));
          },
          child: Container(
            height: 44,
            alignment: Alignment.center,
            child: CustomPaint(
              size: Size(constraints.maxWidth, 4),
              painter: _SliderPainter(
                value: _effectiveValue,
                min: widget.min,
                max: widget.max,
                enabled: widget.enabled,
                colors: context.colors,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SliderPainter extends CustomPainter {
  final double value;
  final double min;
  final double max;
  final bool enabled;
  final AppColors colors;

  _SliderPainter({
    required this.value,
    required this.min,
    required this.max,
    required this.enabled,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final trackHeight = size.height;
    final thumbRadius = 10.0;

    // 绘制非激活轨道
    final inactiveTrackPaint = Paint()
      ..color = enabled ? colors.secondary : colors.disabled
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, trackHeight),
        Radius.circular(trackHeight / 2),
      ),
      inactiveTrackPaint,
    );

    // 计算激活部分的宽度
    final fraction = ((value - min) / (max - min)).clamp(0.0, 1.0);
    final activeWidth = size.width * fraction;

    // 绘制激活轨道
    if (activeWidth > 0) {
      final activeTrackPaint = Paint()
        ..color = enabled ? colors.primary : colors.disabled
        ..style = PaintingStyle.fill;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, activeWidth, trackHeight),
          Radius.circular(trackHeight / 2),
        ),
        activeTrackPaint,
      );
    }

    // 绘制滑块
    final thumbX = activeWidth;
    final thumbY = trackHeight / 2;

    // 绘制滑块阴影
    final shadowPaint = Paint()
      ..color = colors.elevation.withOpacity(0.3)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    canvas.drawCircle(
      Offset(thumbX, thumbY + 2),
      thumbRadius,
      shadowPaint,
    );

    // 绘制滑块
    final thumbPaint = Paint()
      ..color = enabled ? colors.primary : colors.disabled
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(thumbX, thumbY),
      thumbRadius,
      thumbPaint,
    );

    // 绘制滑块内圆
    final thumbInnerPaint = Paint()
      ..color = colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(thumbX, thumbY),
      thumbRadius - 3,
      thumbInnerPaint,
    );
  }

  @override
  bool shouldRepaint(_SliderPainter oldDelegate) {
    return oldDelegate.value != value || oldDelegate.enabled != enabled;
  }
}
