import 'package:json_annotation/json_annotation.dart';

part 'CustomApiDetailResponse.g.dart';

/// 自定义API详情响应
@JsonSerializable()
class CustomApiDetailResponse {
  final String? content;
  final String? dataType;

  CustomApiDetailResponse({
    this.content,
    this.dataType,
  });

  factory CustomApiDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomApiDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CustomApiDetailResponseToJson(this);
}
