/// Flutter 中状态管理方案对比
///
/// 这个文件展示了不同的状态管理方案，帮助你选择最适合的方式

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/model/agreement_detail.dart';
import '../../domain/usecase/agreement/GetAgreementUseCase.dart';
import '../../domain/usecase/agreement/CheckAgreementUseCase.dart';
import '../../domain/usecase/agreement/AgreeAgreementUseCase.dart';

// ==================== 方案 1: ChangeNotifier (推荐) ====================
// 最简单、最 Flutter 化的方式
// 类似 Android 的 LiveData + ViewModel 的组合

@injectable
class AgreementNotifier extends ChangeNotifier {
  final GetAgreementUseCase _getAgreementUseCase;
  final CheckAgreementUseCase _checkAgreementUseCase;
  final AgreeAgreementUseCase _agreeAgreementUseCase;

  AgreementNotifier(
    this._getAgreementUseCase,
    this._checkAgreementUseCase,
    this._agreeAgreementUseCase,
  );

  // 状态
  AgreementDetail? _agreement;
  AgreementDetail? get agreement => _agreement;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // 业务逻辑
  Future<void> loadAgreement(String code) async {
    _isLoading = true;
    _error = null;
    notifyListeners(); // 通知 UI 更新

    try {
      _agreement = await _getAgreementUseCase.call(code);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners(); // 通知 UI 更新
    }
  }

  Future<void> agreeToPolicy() async {
    await _agreeAgreementUseCase.call();
    notifyListeners();
  }
}

// ==================== 方案 2: 不使用状态管理，直接在 Widget 中调用 ====================
// 最简单，但不推荐用于复杂页面

// 直接在 StatefulWidget 中使用：
/*
class AgreementPageSimple extends StatefulWidget {
  @override
  State<AgreementPageSimple> createState() => _AgreementPageSimpleState();
}

class _AgreementPageSimpleState extends State<AgreementPageSimple> {
  late final GetAgreementUseCase _useCase;
  AgreementDetail? _agreement;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _useCase = getIt<GetAgreementUseCase>();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final result = await _useCase.call('privacy_policy');
      setState(() {
        _agreement = result;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return CircularProgressIndicator();
    return Text(_agreement?.title ?? '');
  }
}
*/

// ==================== 方案 3: 使用状态类（更结构化）====================
// 类似 Android 的 UiState

class AgreementState {
  final AgreementDetail? agreement;
  final bool isLoading;
  final String? error;
  final bool isAgreed;

  const AgreementState({
    this.agreement,
    this.isLoading = false,
    this.error,
    this.isAgreed = false,
  });

  AgreementState copyWith({
    AgreementDetail? agreement,
    bool? isLoading,
    String? error,
    bool? isAgreed,
  }) {
    return AgreementState(
      agreement: agreement ?? this.agreement,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isAgreed: isAgreed ?? this.isAgreed,
    );
  }
}

@injectable
class AgreementStateNotifier extends ChangeNotifier {
  final GetAgreementUseCase _getAgreementUseCase;
  final CheckAgreementUseCase _checkAgreementUseCase;
  final AgreeAgreementUseCase _agreeAgreementUseCase;

  AgreementStateNotifier(
    this._getAgreementUseCase,
    this._checkAgreementUseCase,
    this._agreeAgreementUseCase,
  );

  // 使用不可变的状态类
  AgreementState _state = const AgreementState();
  AgreementState get state => _state;

  Future<void> loadAgreement(String code) async {
    _state = _state.copyWith(isLoading: true, error: null);
    notifyListeners();

    try {
      final agreement = await _getAgreementUseCase.call(code);
      _state = _state.copyWith(
        agreement: agreement,
        isLoading: false,
      );
    } catch (e) {
      _state = _state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
    notifyListeners();
  }
}

// ==================== 对比总结 ====================
/*
┌─────────────────────────┬──────────────┬──────────────┬─────────────────┐
│         方案            │   复杂度     │   类型安全   │   推荐场景      │
├─────────────────────────┼──────────────┼──────────────┼─────────────────┤
│ ChangeNotifier         │   ⭐⭐       │   ⭐⭐⭐     │  大部分场景     │
│ 直接 StatefulWidget    │   ⭐         │   ⭐⭐⭐     │  简单页面       │
│ State + Notifier       │   ⭐⭐⭐     │   ⭐⭐⭐⭐⭐ │  复杂状态管理   │
│ Bloc/Cubit            │   ⭐⭐⭐⭐   │   ⭐⭐⭐⭐⭐ │  大型项目       │
└─────────────────────────┴──────────────┴──────────────┴─────────────────┘

推荐顺序：
1. ChangeNotifier - 简单直接，适合 90% 的场景
2. State + Notifier - 需要更严格的状态管理时
3. 直接 StatefulWidget - 只适合非常简单的页面
4. Bloc/Cubit - 大型团队项目，需要严格规范时
*/
