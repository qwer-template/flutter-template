// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'CheckVersionResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckVersionResponse _$CheckVersionResponseFromJson(
  Map<String, dynamic> json,
) => CheckVersionResponse(
  description: json['description'] as String?,
  version: json['version'] as String?,
  downloadUrl: json['downloadUrl'] as String?,
  updateType: (json['updateType'] as num?)?.toInt(),
);

Map<String, dynamic> _$CheckVersionResponseToJson(
  CheckVersionResponse instance,
) => <String, dynamic>{
  'description': instance.description,
  'version': instance.version,
  'downloadUrl': instance.downloadUrl,
  'updateType': instance.updateType,
};
