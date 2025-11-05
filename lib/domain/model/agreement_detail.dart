/// 协议详情模型
class AgreementDetail {
  /// 协议代码
  final String code;

  /// 协议标题
  final String title;

  /// 协议内容（HTML或文本）
  final String content;

  /// 协议版本
  final String? version;

  /// 更新时间
  final DateTime? updateTime;

  AgreementDetail({
    required this.code,
    required this.title,
    required this.content,
    this.version,
    this.updateTime,
  });

  @override
  String toString() {
    return 'AgreementDetail(code: $code, title: $title, version: $version)';
  }
}
