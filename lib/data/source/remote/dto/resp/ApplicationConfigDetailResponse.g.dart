// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ApplicationConfigDetailResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplicationConfigDetailResponse _$ApplicationConfigDetailResponseFromJson(
  Map<String, dynamic> json,
) => ApplicationConfigDetailResponse(
  id: json['id'] as String?,
  applicationId: json['applicationId'] as String?,
  platform: json['platform'] as String?,
  version: json['version'] as String?,
  channelCode: json['channelCode'] as String?,
  configData: json['configData'] as String?,
  status: json['status'] as String?,
  remark: json['remark'] as String?,
);

Map<String, dynamic> _$ApplicationConfigDetailResponseToJson(
  ApplicationConfigDetailResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'applicationId': instance.applicationId,
  'platform': instance.platform,
  'version': instance.version,
  'channelCode': instance.channelCode,
  'configData': instance.configData,
  'status': instance.status,
  'remark': instance.remark,
};
