import 'package:json_annotation/json_annotation.dart';

part 'CustomApiDetailRequest.g.dart';

/// 自定义API详情请求
@JsonSerializable()
class CustomApiDetailRequest {
  final String applicationId;
  final String code;
  final String platform;
  final String version;
  final String? channelCode;

  CustomApiDetailRequest({
    required this.applicationId,
    required this.code,
    required this.platform,
    required this.version,
    this.channelCode,
  });

  factory CustomApiDetailRequest.fromJson(Map<String, dynamic> json) =>
      _$CustomApiDetailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CustomApiDetailRequestToJson(this);
}
