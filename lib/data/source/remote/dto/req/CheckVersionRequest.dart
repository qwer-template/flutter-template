import 'package:json_annotation/json_annotation.dart';

part 'CheckVersionRequest.g.dart';

/// 检查版本更新请求
@JsonSerializable()
class CheckVersionRequest {
  final String applicationId;
  final String channelCode;
  final String version;

  CheckVersionRequest({
    required this.applicationId,
    required this.channelCode,
    required this.version,
  });

  factory CheckVersionRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckVersionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CheckVersionRequestToJson(this);
}
