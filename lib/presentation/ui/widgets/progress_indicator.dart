import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// CircularProgressIndicator - 圆形进度指示器
class CircularProgressIndicator extends StatefulWidget {
  final double? value; // null表示indeterminate
  final Color? color;
  final Color? trackColor;
  final double strokeWidth;
  final double size;

  const CircularProgressIndicator({
    super.key,
    this.value,
    this.color,
    this.trackColor,
    this.strokeWidth = 4.0,
    this.size = 44.0,
  });

  @override
  State<CircularProgressIndicator> createState() =>
      _CircularProgressIndicatorState();
}

class _CircularProgressIndicatorState extends State<CircularProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1332),
      vsync: this,
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(CircularProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveColor = widget.color ?? context.colors.primary;
    final effectiveTrackColor =
        widget.trackColor ?? const Color(0xFFE5E7EB);

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _CircularProgressPainter(
              value: widget.value,
              progress: _controller.value,
              color: effectiveColor,
              trackColor: effectiveTrackColor,
              strokeWidth: widget.strokeWidth,
            ),
          );
        },
      ),
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double? value;
  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  _CircularProgressPainter({
    required this.value,
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw track
    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    // Draw progress
    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    if (value != null) {
      // Determinate
      final sweepAngle = 2 * math.pi * value!.clamp(0.0, 1.0);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    } else {
      // Indeterminate
      final startAngle = progress * 2 * math.pi;
      final sweepAngle = math.pi * 0.75;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle - math.pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// LinearProgressIndicator - 线性进度指示器
class LinearProgressIndicator extends StatefulWidget {
  final double? value; // null表示indeterminate
  final Color? color;
  final Color? trackColor;
  final double height;

  const LinearProgressIndicator({
    super.key,
    this.value,
    this.color,
    this.trackColor,
    this.height = 4.0,
  });

  @override
  State<LinearProgressIndicator> createState() =>
      _LinearProgressIndicatorState();
}

class _LinearProgressIndicatorState extends State<LinearProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(LinearProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveColor = widget.color ?? context.colors.primary;
    final effectiveTrackColor =
        widget.trackColor ?? context.colors.outline.withOpacity(0.2);

    return SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _LinearProgressPainter(
              value: widget.value,
              progress: _controller.value,
              color: effectiveColor,
              trackColor: effectiveTrackColor,
            ),
          );
        },
      ),
    );
  }
}

class _LinearProgressPainter extends CustomPainter {
  final double? value;
  final double progress;
  final Color color;
  final Color trackColor;

  _LinearProgressPainter({
    required this.value,
    required this.progress,
    required this.color,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw track
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(size.height / 2),
      ),
      trackPaint,
    );

    // Draw progress
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    if (value != null) {
      // Determinate
      final progressWidth = size.width * value!.clamp(0.0, 1.0);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, progressWidth, size.height),
          Radius.circular(size.height / 2),
        ),
        progressPaint,
      );
    } else {
      // Indeterminate - simple animated bar
      final barWidth = size.width * 0.3;
      final barX =
          (size.width + barWidth) * progress - barWidth;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(barX, 0, barWidth, size.height),
          Radius.circular(size.height / 2),
        ),
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_LinearProgressPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor;
  }
}
