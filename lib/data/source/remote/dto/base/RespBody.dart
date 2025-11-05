/// API 响应基类
/// 对应 Kotlin 的 RespBody<T>
class RespBody<T> {
  /// 错误代码，"0" 表示成功
  final String? errorCode;

  /// 错误或成功的描述信息
  final String? value;

  /// 响应数据
  final T? data;

  /// 系统当前时间
  final String? systemCurrentTime;

  RespBody({
    this.errorCode,
    this.value,
    this.data,
    this.systemCurrentTime,
  });

  factory RespBody.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return RespBody<T>(
      errorCode: json['errorCode'] as String?,
      value: json['value'] as String?,
      systemCurrentTime: json['systemCurrentTime'] as String?,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'] as T?,
    );
  }

  /// 判断请求是否成功
  bool get isSuccess => errorCode == '0' || errorCode == null;

  /// 创建成功响应
  static RespBody<T> success<T>({T? data}) {
    return RespBody<T>(
      errorCode: '0',
      value: '成功',
      data: data,
    );
  }

  /// 创建失败响应
  static RespBody<T> fail<T>(String? errorCode, String? value) {
    return RespBody<T>(
      errorCode: errorCode,
      value: value,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'errorCode': errorCode,
      'value': value,
      'data': data,
      'systemCurrentTime': systemCurrentTime,
    };
  }
}
