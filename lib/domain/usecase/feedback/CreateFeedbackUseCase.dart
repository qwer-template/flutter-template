import 'package:injectable/injectable.dart';

import '../../repository/feedback_repository.dart';

/// 提交反馈用例
@injectable
class CreateFeedbackUseCase {
  final FeedbackRepository _feedbackRepository;

  static const int maxLength = 500;

  CreateFeedbackUseCase(this._feedbackRepository);

  Future<void> call(String content) async {
    final trimmedContent = content.trim();

    if (trimmedContent.isEmpty) {
      throw ArgumentError('请输入反馈内容');
    }

    if (trimmedContent.length > maxLength) {
      throw ArgumentError('反馈内容超过最大字数限制');
    }

    await _feedbackRepository.submitFeedback(trimmedContent);
  }
}
