import 'package:json_annotation/json_annotation.dart';

part 'FeedbackCreateRequest.g.dart';

/// 创建用户反馈请求
@JsonSerializable()
class FeedbackCreateRequest {
  final String content;

  FeedbackCreateRequest({
    required this.content,
  });

  factory FeedbackCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$FeedbackCreateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FeedbackCreateRequestToJson(this);
}
