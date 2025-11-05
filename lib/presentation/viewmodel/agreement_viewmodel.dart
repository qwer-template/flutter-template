import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/model/agreement_detail.dart';
import '../../domain/usecase/agreement/AgreeAgreementUseCase.dart';
import '../../domain/usecase/agreement/CheckAgreementUseCase.dart';
import '../../domain/usecase/agreement/GetAgreementUseCase.dart';

/// 协议页面的 ViewModel
/// 使用 injectable 自动注入依赖
/// 使用 ChangeNotifier 进行状态管理
@injectable
class AgreementViewModel extends ChangeNotifier {
  final GetAgreementUseCase _getAgreementUseCase;
  final CheckAgreementUseCase _checkAgreementUseCase;
  final AgreeAgreementUseCase _agreeAgreementUseCase;

  // ✅ 依赖通过 get_it 自动注入
  AgreementViewModel(
    this._getAgreementUseCase,
    this._checkAgreementUseCase,
    this._agreeAgreementUseCase,
  ) {
    // 初始化时检查协议状态
    _isAgreed = _checkAgreementUseCase.call();
  }

  // ==================== 状态 ====================
  AgreementDetail? _agreement;
  AgreementDetail? get agreement => _agreement;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool _isAgreed = false;
  bool get isAgreed => _isAgreed;

  // ==================== 业务逻辑 ====================

  /// 加载协议内容
  Future<void> loadAgreement(String code) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _agreement = await _getAgreementUseCase.call(code);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 同意协议
  Future<void> agreeToPolicy() async {
    try {
      await _agreeAgreementUseCase.call();
      _isAgreed = true;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// 重新加载
  Future<void> reload(String code) async {
    return loadAgreement(code);
  }
}
