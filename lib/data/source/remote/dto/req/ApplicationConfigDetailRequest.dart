import 'package:json_annotation/json_annotation.dart';

part 'ApplicationConfigDetailRequest.g.dart';

/// 应用配置详情请求
@JsonSerializable()
class ApplicationConfigDetailRequest {
  final String applicationId;
  final String platform;
  final String version;
  final String? channelCode;

  ApplicationConfigDetailRequest({
    required this.applicationId,
    required this.platform,
    required this.version,
    this.channelCode,
  });

  factory ApplicationConfigDetailRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplicationConfigDetailRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ApplicationConfigDetailRequestToJson(this);
}
