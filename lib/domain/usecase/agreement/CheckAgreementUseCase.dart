import 'package:injectable/injectable.dart';

import '../../repository/agreement_repository.dart';

/// 检查协议同意状态用例
@injectable
class CheckAgreementUseCase {
  final AgreementRepository _agreementRepository;

  CheckAgreementUseCase(this._agreementRepository);

  bool call() {
    return _agreementRepository.getPrivacyPolicyStatus();
  }
}
