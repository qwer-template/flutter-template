// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'CustomApiDetailRequest.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomApiDetailRequest _$CustomApiDetailRequestFromJson(
  Map<String, dynamic> json,
) => CustomApiDetailRequest(
  applicationId: json['applicationId'] as String,
  code: json['code'] as String,
  platform: json['platform'] as String,
  version: json['version'] as String,
  channelCode: json['channelCode'] as String?,
);

Map<String, dynamic> _$CustomApiDetailRequestToJson(
  CustomApiDetailRequest instance,
) => <String, dynamic>{
  'applicationId': instance.applicationId,
  'code': instance.code,
  'platform': instance.platform,
  'version': instance.version,
  'channelCode': instance.channelCode,
};
