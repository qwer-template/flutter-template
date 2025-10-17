import 'package:flutter/widgets.dart' hide Text;
import 'dart:async';
import '../../theme/theme.dart';
import 'text.dart';

/// Snackbar管理器 - 全局单例
class SnackbarManager {
  static final SnackbarManager _instance = SnackbarManager._internal();
  factory SnackbarManager() => _instance;
  SnackbarManager._internal();

  final StreamController<SnackbarData?> _controller =
      StreamController<SnackbarData?>.broadcast();
  Stream<SnackbarData?> get stream => _controller.stream;

  void show(
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
  }) {
    _controller.add(SnackbarData(
      message: message,
      actionLabel: actionLabel,
      onAction: onAction,
      duration: duration,
    ));
  }

  void hide() {
    _controller.add(null);
  }

  void dispose() {
    _controller.close();
  }
}

/// Snackbar数据
class SnackbarData {
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;

  const SnackbarData({
    required this.message,
    this.actionLabel,
    this.onAction,
    this.duration = const Duration(seconds: 4),
  });
}

/// Snackbar组件 - 用于显示消息和操作
class Snackbar extends StatefulWidget {
  const Snackbar({super.key});

  @override
  State<Snackbar> createState() => _SnackbarState();
}

class _SnackbarState extends State<Snackbar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  SnackbarData? _currentSnackbar;
  Timer? _hideTimer;
  StreamSubscription<SnackbarData?>? _subscription;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _subscription = SnackbarManager().stream.listen((snackbarData) {
      if (snackbarData != null) {
        _showSnackbar(snackbarData);
      } else {
        _hideSnackbar();
      }
    });
  }

  void _showSnackbar(SnackbarData snackbarData) {
    _hideTimer?.cancel();

    setState(() {
      _currentSnackbar = snackbarData;
    });

    _controller.forward();

    _hideTimer = Timer(snackbarData.duration, () {
      _hideSnackbar();
    });
  }

  void _hideSnackbar() {
    _controller.reverse().then((_) {
      if (mounted) {
        setState(() {
          _currentSnackbar = null;
        });
      }
    });
    _hideTimer?.cancel();
  }

  @override
  void dispose() {
    _controller.dispose();
    _hideTimer?.cancel();
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_currentSnackbar == null) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      child: IgnorePointer(
        ignoring: false,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                constraints: const BoxConstraints(maxWidth: 600),
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: context.colors.elevation.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _currentSnackbar!.message,
                        style: context.typography.body2.copyWith(
                          color: context.colors.onPrimary,
                        ),
                      ),
                    ),
                    if (_currentSnackbar!.actionLabel != null) ...[
                      const SizedBox(width: 16),
                      GestureDetector(
                        onTap: () {
                          _currentSnackbar!.onAction?.call();
                          _hideSnackbar();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Text(
                            _currentSnackbar!.actionLabel!,
                            style: context.typography.button.copyWith(
                              color: context.colors.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
