import 'package:json_annotation/json_annotation.dart';

part 'CarouselResponse.g.dart';

/// 轮播图列表项响应 DTO
@JsonSerializable()
class CarouselResponse {
  final String? id;
  final String? title;
  final String? description;
  final String? imageUrl;
  final String? dataType;
  final String? content;

  CarouselResponse({
    this.id,
    this.title,
    this.description,
    this.imageUrl,
    this.dataType,
    this.content,
  });

  factory CarouselResponse.fromJson(Map<String, dynamic> json) =>
      _$CarouselResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CarouselResponseToJson(this);
}
