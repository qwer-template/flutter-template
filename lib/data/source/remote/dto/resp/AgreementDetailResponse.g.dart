// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AgreementDetailResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgreementDetailResponse _$AgreementDetailResponseFromJson(
  Map<String, dynamic> json,
) => AgreementDetailResponse(
  code: json['code'] as String?,
  title: json['title'] as String?,
  content: json['content'] as String?,
  version: json['version'] as String?,
  updateTime: json['updateTime'] as String?,
);

Map<String, dynamic> _$AgreementDetailResponseToJson(
  AgreementDetailResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'title': instance.title,
  'content': instance.content,
  'version': instance.version,
  'updateTime': instance.updateTime,
};
