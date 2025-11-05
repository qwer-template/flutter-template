/// 反馈仓库接口
abstract class FeedbackRepository {
  /// 提交用户反馈
  /// [content] 反馈内容
  Future<void> submitFeedback(String content);
}
