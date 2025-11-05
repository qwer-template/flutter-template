// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'CheckVersionRequest.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckVersionRequest _$CheckVersionRequestFromJson(Map<String, dynamic> json) =>
    CheckVersionRequest(
      applicationId: json['applicationId'] as String,
      channelCode: json['channelCode'] as String,
      version: json['version'] as String,
    );

Map<String, dynamic> _$CheckVersionRequestToJson(
  CheckVersionRequest instance,
) => <String, dynamic>{
  'applicationId': instance.applicationId,
  'channelCode': instance.channelCode,
  'version': instance.version,
};
