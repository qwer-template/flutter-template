import 'package:json_annotation/json_annotation.dart';

part 'AgreementDetailRequest.g.dart';

/// 协议详情请求 DTO
@JsonSerializable()
class AgreementDetailRequest {
  final String applicationId;
  final String code;

  AgreementDetailRequest({
    required this.applicationId,
    required this.code,
  });

  factory AgreementDetailRequest.fromJson(Map<String, dynamic> json) =>
      _$AgreementDetailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AgreementDetailRequestToJson(this);
}
