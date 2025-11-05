import 'package:injectable/injectable.dart';

import '../../model/agreement_detail.dart';
import '../../repository/agreement_repository.dart';

/// 获取协议详情用例
@injectable
class GetAgreementUseCase {
  final AgreementRepository _agreementRepository;

  GetAgreementUseCase(this._agreementRepository);

  Future<AgreementDetail> call(String code) async {
    return await _agreementRepository.getAgreementDetail(code);
  }
}
