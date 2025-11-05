// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'CarouselResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarouselResponse _$CarouselResponseFromJson(Map<String, dynamic> json) =>
    CarouselResponse(
      id: json['id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      dataType: json['dataType'] as String?,
      content: json['content'] as String?,
    );

Map<String, dynamic> _$CarouselResponseToJson(CarouselResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'dataType': instance.dataType,
      'content': instance.content,
    };
