import 'package:flutter/widgets.dart';

/// Skeleton骨架屏组件
class Skeleton extends StatefulWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final bool useShimmer;

  const Skeleton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.useShimmer = true,
  });

  /// 圆形骨架屏
  const Skeleton.circle({
    super.key,
    required double size,
    this.useShimmer = true,
  })  : width = size,
        height = size,
        borderRadius = null;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.useShimmer
          ? const Duration(milliseconds: 1200)
          : const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveBorderRadius = widget.borderRadius ?? BorderRadius.circular(8);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: effectiveBorderRadius,
          ),
          child: CustomPaint(
            painter: widget.useShimmer
                ? _ShimmerSkeletonPainter(progress: _controller.value)
                : _PulseSkeletonPainter(progress: _controller.value),
          ),
        );
      },
    );
  }
}

/// Shimmer效果绘制
class _ShimmerSkeletonPainter extends CustomPainter {
  final double progress;

  _ShimmerSkeletonPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // 基础背景色
    paint.color = const Color(0xFFE5E7EB);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );

    // Shimmer渐变效果
    final shimmerWidth = size.width * 0.5;
    final shimmerX = -shimmerWidth + (size.width + shimmerWidth * 2) * progress;

    paint.shader = LinearGradient(
      colors: const [
        Color(0xFFE5E7EB),
        Color(0xFFF3F4F6),
        Color(0xFFE5E7EB),
      ],
      stops: const [0.0, 0.5, 1.0],
    ).createShader(Rect.fromLTWH(shimmerX, 0, shimmerWidth, size.height));

    canvas.drawRect(
      Rect.fromLTWH(shimmerX, 0, shimmerWidth, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(_ShimmerSkeletonPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

/// Pulse效果绘制
class _PulseSkeletonPainter extends CustomPainter {
  final double progress;

  _PulseSkeletonPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    // 使用progress创建呼吸效果 (0.3 - 0.8)
    final opacity = 0.3 + (0.5 * (1 - (progress - 0.5).abs() * 2));

    final paint = Paint()
      ..color = const Color(0xFFE5E7EB).withOpacity(opacity)
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(_PulseSkeletonPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
