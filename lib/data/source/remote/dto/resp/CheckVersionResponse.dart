import 'package:json_annotation/json_annotation.dart';

part 'CheckVersionResponse.g.dart';

/// 检查版本响应
@JsonSerializable()
class CheckVersionResponse {
  final String? description;
  final String? version;
  final String? downloadUrl;

  /// 更新类型：0-强制更新，1-一般更新，2-静默更新，3-可忽略更新，4-静默可忽略更新
  final int? updateType;

  CheckVersionResponse({
    this.description,
    this.version,
    this.downloadUrl,
    this.updateType,
  });

  factory CheckVersionResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckVersionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CheckVersionResponseToJson(this);
}
