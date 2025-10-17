import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// PullToRefresh - 下拉刷新组件
class PullToRefresh extends StatefulWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final Color? color;
  final double displacement;

  const PullToRefresh({
    super.key,
    required this.child,
    required this.onRefresh,
    this.color,
    this.displacement = 40.0,
  });

  @override
  State<PullToRefresh> createState() => _PullToRefreshState();
}

class _PullToRefreshState extends State<PullToRefresh>
    with SingleTickerProviderStateMixin {
  bool _isRefreshing = false;
  double _dragOffset = 0.0;
  late AnimationController _controller;

  static const double _refreshTriggerDistance = 80.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;

    setState(() {
      _isRefreshing = true;
    });

    _controller.repeat();

    try {
      await widget.onRefresh();
    } finally {
      _controller.stop();
      _controller.reset();
      setState(() {
        _isRefreshing = false;
        _dragOffset = 0.0;
      });
    }
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification is ScrollUpdateNotification) {
      if (!_isRefreshing && notification.metrics.pixels <= 0) {
        setState(() {
          _dragOffset = (-notification.metrics.pixels).clamp(0.0, _refreshTriggerDistance * 1.5);
        });
      }
    } else if (notification is ScrollEndNotification) {
      if (_dragOffset >= _refreshTriggerDistance && !_isRefreshing) {
        _handleRefresh();
      } else {
        setState(() {
          _dragOffset = 0.0;
        });
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScrollNotification,
      child: Stack(
        children: [
          widget.child,
          if (_dragOffset > 0 || _isRefreshing)
            Positioned(
              top: _dragOffset - 40,
              left: 0,
              right: 0,
              child: Center(
                child: _RefreshIndicator(
                  isRefreshing: _isRefreshing,
                  progress: (_dragOffset / _refreshTriggerDistance).clamp(0.0, 1.0),
                  controller: _controller,
                  color: widget.color ?? context.colors.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RefreshIndicator extends StatelessWidget {
  final bool isRefreshing;
  final double progress;
  final AnimationController controller;
  final Color color;

  const _RefreshIndicator({
    required this.isRefreshing,
    required this.progress,
    required this.controller,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: context.colors.surface,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: context.colors.elevation.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            return Transform.rotate(
              angle: isRefreshing ? controller.value * 6.28 : progress * 6.28,
              child: CustomPaint(
                size: const Size(20, 20),
                painter: _CircularProgressPainter(
                  color: color,
                  progress: isRefreshing ? 0.75 : progress,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  final Color color;
  final double progress;

  _CircularProgressPainter({
    required this.color,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -1.57, // -90 degrees
      progress * 6.28, // progress * 360 degrees
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
