import 'package:json_annotation/json_annotation.dart';

part 'AgreementDetailResponse.g.dart';

/// 协议详情响应 DTO
@JsonSerializable()
class AgreementDetailResponse {
  final String? code;
  final String? title;
  final String? content;
  final String? version;
  final String? updateTime;

  AgreementDetailResponse({
    this.code,
    this.title,
    this.content,
    this.version,
    this.updateTime,
  });

  factory AgreementDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$AgreementDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AgreementDetailResponseToJson(this);
}
