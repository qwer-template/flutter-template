import 'package:injectable/injectable.dart';

import '../../repository/agreement_repository.dart';

/// 同意协议用例
@injectable
class AgreeAgreementUseCase {
  final AgreementRepository _agreementRepository;

  AgreeAgreementUseCase(this._agreementRepository);

  Future<void> call() async {
    await _agreementRepository.setPrivacyPolicyStatus(true);
  }
}
