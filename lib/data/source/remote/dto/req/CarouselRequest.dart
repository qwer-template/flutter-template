import 'package:json_annotation/json_annotation.dart';

part 'CarouselRequest.g.dart';

/// 轮播图请求 DTO
@JsonSerializable()
class CarouselRequest {
  final String applicationId;
  final String moduleCode;

  CarouselRequest({
    required this.applicationId,
    required this.moduleCode,
  });

  factory CarouselRequest.fromJson(Map<String, dynamic> json) =>
      _$CarouselRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CarouselRequestToJson(this);
}
