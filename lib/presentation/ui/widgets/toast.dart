import 'package:flutter/widgets.dart' hide Text;
import 'dart:async';
import '../../theme/theme.dart';
import 'text.dart';

/// Toast管理器 - 全局单例
class ToastManager {
  static final ToastManager _instance = ToastManager._internal();
  factory ToastManager() => _instance;
  ToastManager._internal();

  final StreamController<ToastData?> _controller = StreamController<ToastData?>.broadcast();
  Stream<ToastData?> get stream => _controller.stream;

  void show(String message, {Duration duration = const Duration(seconds: 2)}) {
    _controller.add(ToastData(message: message, duration: duration));
  }

  void hide() {
    _controller.add(null);
  }

  void dispose() {
    _controller.close();
  }
}

/// Toast数据
class ToastData {
  final String message;
  final Duration duration;

  const ToastData({
    required this.message,
    this.duration = const Duration(seconds: 2),
  });
}

/// Toast组件 - 用于显示临时消息
class Toast extends StatefulWidget {
  const Toast({super.key});

  @override
  State<Toast> createState() => _ToastState();
}

class _ToastState extends State<Toast> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  ToastData? _currentToast;
  Timer? _hideTimer;
  StreamSubscription<ToastData?>? _subscription;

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

    _subscription = ToastManager().stream.listen((toastData) {
      if (toastData != null) {
        _showToast(toastData);
      } else {
        _hideToast();
      }
    });
  }

  void _showToast(ToastData toastData) {
    _hideTimer?.cancel();

    setState(() {
      _currentToast = toastData;
    });

    _controller.forward();

    _hideTimer = Timer(toastData.duration, () {
      _hideToast();
    });
  }

  void _hideToast() {
    _controller.reverse().then((_) {
      if (mounted) {
        setState(() {
          _currentToast = null;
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
    if (_currentToast == null) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      child: IgnorePointer(
        ignoring: true,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Container(
                margin: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 100,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xCC000000),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  _currentToast!.message,
                  style: context.typography.body2.copyWith(
                    color: const Color(0xFFFFFFFF),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
