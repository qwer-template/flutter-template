import 'package:json_annotation/json_annotation.dart';

part 'ApplicationConfigDetailResponse.g.dart';

/// 应用配置详情响应
@JsonSerializable()
class ApplicationConfigDetailResponse {
  final String? id;
  final String? applicationId;
  final String? platform;
  final String? version;
  final String? channelCode;
  final String? configData;
  final String? status;
  final String? remark;

  ApplicationConfigDetailResponse({
    this.id,
    this.applicationId,
    this.platform,
    this.version,
    this.channelCode,
    this.configData,
    this.status,
    this.remark,
  });

  factory ApplicationConfigDetailResponse.fromJson(
          Map<String, dynamic> json) =>
      _$ApplicationConfigDetailResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ApplicationConfigDetailResponseToJson(this);
}
