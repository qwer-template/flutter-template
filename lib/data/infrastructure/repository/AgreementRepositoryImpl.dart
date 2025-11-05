import 'package:injectable/injectable.dart';

import '../../../domain/model/agreement_detail.dart';
import '../../../domain/repository/agreement_repository.dart';
import '../../source/local/preferences/app_preferences_data_source.dart';
import '../../source/remote/api/up_app_manage_service.dart';
import '../../source/remote/dto/req/AgreementDetailRequest.dart';
import '../mapper/agreement_mapper.dart';

/// 协议仓库实现
@LazySingleton(as: AgreementRepository)
class AgreementRepositoryImpl implements AgreementRepository {
  final UpAppManageService _upAppManageService;
  final AppPreferencesDataSource _appPreferencesDataSource;
  final String _applicationId;

  AgreementRepositoryImpl(
    this._upAppManageService,
    this._appPreferencesDataSource,
    @Named('applicationId') this._applicationId,
  );

  @override
  Future<AgreementDetail> getAgreementDetail(String code) async {
    try {
      final response = await _upAppManageService.getAgreementDetail(
        AgreementDetailRequest(
          applicationId: _applicationId,
          code: code,
        ),
      );

      if (response.isSuccess && response.data != null) {
        final agreementDetail = AgreementMapper.toDomain(response.data!);
        if (agreementDetail != null) {
          return agreementDetail;
        } else {
          throw Exception('协议数据无效');
        }
      } else {
        throw Exception(response.value ?? '获取协议失败');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  bool getPrivacyPolicyStatus() {
    return _appPreferencesDataSource.getPrivacyPolicyStatus();
  }

  @override
  Future<void> setPrivacyPolicyStatus(bool status) async {
    await _appPreferencesDataSource.setPrivacyPolicyStatus(status);
  }
}
