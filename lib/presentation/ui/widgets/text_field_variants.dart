import 'package:flutter/widgets.dart' hide Text, TextField;
import '../../theme/theme.dart';
import 'text.dart';

/// OutlinedTextField - 带边框的文本输入框
class OutlinedTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? label;
  final String? placeholder;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool enabled;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final Color? borderColor;
  final Color? focusedBorderColor;

  const OutlinedTextField({
    super.key,
    this.controller,
    this.label,
    this.placeholder,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.enabled = true,
    this.maxLines = 1,
    this.onChanged,
    this.borderColor,
    this.focusedBorderColor,
  });

  @override
  State<OutlinedTextField> createState() => _OutlinedTextFieldState();
}

class _OutlinedTextFieldState extends State<OutlinedTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final effectiveBorderColor =
        widget.borderColor ?? context.colors.outline;
    final effectiveFocusedBorderColor =
        widget.focusedBorderColor ?? context.colors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: context.typography.label2,
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: widget.enabled
                  ? (_isFocused
                      ? effectiveFocusedBorderColor
                      : effectiveBorderColor)
                  : context.colors.disabled,
              width: _isFocused ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              if (widget.prefixIcon != null) ...[
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: widget.prefixIcon,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: AbsorbPointer(
                  absorbing: !widget.enabled,
                  child: EditableText(
                    controller: widget.controller ?? TextEditingController(),
                    focusNode: _focusNode,
                    style: context.typography.input.copyWith(
                      color: widget.enabled
                          ? context.colors.text
                          : context.colors.textDisabled,
                    ),
                    cursorColor: context.colors.primary,
                    backgroundCursorColor: context.colors.surface,
                    obscureText: widget.obscureText,
                    maxLines: widget.maxLines,
                    onChanged: widget.onChanged,
                  ),
                ),
              ),
              if (widget.suffixIcon != null) ...[
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: widget.suffixIcon,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// UnderlinedTextField - 带下划线的文本输入框
class UnderlinedTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? label;
  final String? placeholder;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool enabled;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final Color? underlineColor;
  final Color? focusedUnderlineColor;

  const UnderlinedTextField({
    super.key,
    this.controller,
    this.label,
    this.placeholder,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.enabled = true,
    this.maxLines = 1,
    this.onChanged,
    this.underlineColor,
    this.focusedUnderlineColor,
  });

  @override
  State<UnderlinedTextField> createState() => _UnderlinedTextFieldState();
}

class _UnderlinedTextFieldState extends State<UnderlinedTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final effectiveUnderlineColor =
        widget.underlineColor ?? context.colors.outline;
    final effectiveFocusedUnderlineColor =
        widget.focusedUnderlineColor ?? context.colors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: context.typography.label2,
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: widget.enabled
                    ? (_isFocused
                        ? effectiveFocusedUnderlineColor
                        : effectiveUnderlineColor)
                    : context.colors.disabled,
                width: _isFocused ? 2 : 1,
              ),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              if (widget.prefixIcon != null) ...[
                widget.prefixIcon!,
                const SizedBox(width: 8),
              ],
              Expanded(
                child: AbsorbPointer(
                  absorbing: !widget.enabled,
                  child: EditableText(
                    controller: widget.controller ?? TextEditingController(),
                    focusNode: _focusNode,
                    style: context.typography.input.copyWith(
                      color: widget.enabled
                          ? context.colors.text
                          : context.colors.textDisabled,
                    ),
                    cursorColor: context.colors.primary,
                    backgroundCursorColor: context.colors.surface,
                    obscureText: widget.obscureText,
                    maxLines: widget.maxLines,
                    onChanged: widget.onChanged,
                  ),
                ),
              ),
              if (widget.suffixIcon != null) ...[
                const SizedBox(width: 8),
                widget.suffixIcon!,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
