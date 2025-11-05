// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ApplicationConfigDetailRequest.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplicationConfigDetailRequest _$ApplicationConfigDetailRequestFromJson(
  Map<String, dynamic> json,
) => ApplicationConfigDetailRequest(
  applicationId: json['applicationId'] as String,
  platform: json['platform'] as String,
  version: json['version'] as String,
  channelCode: json['channelCode'] as String?,
);

Map<String, dynamic> _$ApplicationConfigDetailRequestToJson(
  ApplicationConfigDetailRequest instance,
) => <String, dynamic>{
  'applicationId': instance.applicationId,
  'platform': instance.platform,
  'version': instance.version,
  'channelCode': instance.channelCode,
};
