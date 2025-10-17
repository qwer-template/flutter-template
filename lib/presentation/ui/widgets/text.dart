import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter/widgets.dart' hide Text;
import '../../theme/theme.dart';

/// 自定义Text组件，提供与主题系统集成的文本显示
///
/// 这是对Flutter原生Text的封装，自动使用主题颜色
class Text extends StatelessWidget {
  final String? text;
  final InlineSpan? textSpan;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final bool? softWrap;
  final TextOverflow? overflow;
  final int? maxLines;
  final int? minLines;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final double? letterSpacing;
  final double? height;
  final TextDecoration? decoration;

  const Text(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.textDirection,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.minLines,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.letterSpacing,
    this.height,
    this.decoration,
  }) : textSpan = null;

  const Text.rich(
    this.textSpan, {
    super.key,
    this.style,
    this.textAlign,
    this.textDirection,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.minLines,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.letterSpacing,
    this.height,
    this.decoration,
  }) : text = null;

  @override
  Widget build(BuildContext context) {
    // 获取默认文本样式和颜色
    final defaultStyle = DefaultTextStyle.of(context).style;
    final defaultColor = color ?? context.colors.text;

    // 合并样式
    TextStyle mergedStyle = (style ?? defaultStyle).copyWith(
      color: color ?? defaultStyle.color ?? defaultColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      letterSpacing: letterSpacing,
      height: height,
      decoration: decoration,
    );

    // 如果是 Text.rich，使用 textSpan
    if (textSpan != null) {
      return widgets.Text.rich(
        textSpan!,
        style: mergedStyle,
        textAlign: textAlign,
        textDirection: textDirection,
        softWrap: softWrap,
        overflow: overflow,
        maxLines: maxLines,
      );
    }

    // 普通 Text
    return widgets.Text(
      text!,
      style: mergedStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      softWrap: softWrap,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}
