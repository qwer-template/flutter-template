import 'package:injectable/injectable.dart';

import '../../../domain/repository/feedback_repository.dart';
import '../../source/remote/api/up_app_manage_service.dart';
import '../../source/remote/dto/req/FeedbackCreateRequest.dart';

/// 反馈仓库实现
@LazySingleton(as: FeedbackRepository)
class FeedbackRepositoryImpl implements FeedbackRepository {
  final UpAppManageService _upAppManageService;

  FeedbackRepositoryImpl(this._upAppManageService);

  @override
  Future<void> submitFeedback(String content) async {
    try {
      final request = FeedbackCreateRequest(content: content);
      final response = await _upAppManageService.createFeedback(request);

      if (response.isSuccess && response.data == true) {
        return;
      } else {
        throw Exception(response.value ?? '提交失败');
      }
    } catch (e) {
      rethrow;
    }
  }
}
