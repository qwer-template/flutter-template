import 'package:flutter/widgets.dart';
import '../../theme/theme.dart';

/// Icon组件 - 基于图片资源
class Icon extends StatelessWidget {
  final String assetPath;
  final double? size;
  final Color? color;
  final BoxFit fit;

  const Icon(
    this.assetPath, {
    super.key,
    this.size,
    this.color,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveSize = size ?? 24.0;
    final effectiveColor = color ?? context.colors.onSurface;

    return SizedBox(
      width: effectiveSize,
      height: effectiveSize,
      child: ColorFiltered(
        colorFilter: ColorFilter.mode(
          effectiveColor,
          BlendMode.srcIn,
        ),
        child: Image.asset(
          assetPath,
          fit: fit,
        ),
      ),
    );
  }
}

/// IconData - 用于创建简单的图标
class IconWidget extends StatelessWidget {
  final IconData icon;
  final double? size;
  final Color? color;

  const IconWidget(
    this.icon, {
    super.key,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveSize = size ?? 24.0;
    final effectiveColor = color ?? context.colors.onSurface;

    return SizedBox(
      width: effectiveSize,
      height: effectiveSize,
      child: CustomPaint(
        painter: _IconPainter(
          icon: icon,
          color: effectiveColor,
        ),
      ),
    );
  }
}

class _IconPainter extends CustomPainter {
  final IconData icon;
  final Color color;

  _IconPainter({
    required this.icon,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: size.width,
          fontFamily: icon.fontFamily,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(_IconPainter oldDelegate) {
    return oldDelegate.icon != icon || oldDelegate.color != color;
  }
}
