import '../model/agreement_detail.dart';

/// 协议仓库接口
abstract class AgreementRepository {
  /// 获取协议详情
  /// [code] 协议代码（如：privacy_policy、user_agreement）
  Future<AgreementDetail> getAgreementDetail(String code);

  /// 获取隐私政策同意状态
  bool getPrivacyPolicyStatus();

  /// 设置隐私政策同意状态
  Future<void> setPrivacyPolicyStatus(bool status);
}
