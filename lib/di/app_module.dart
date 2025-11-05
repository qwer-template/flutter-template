import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/source/remote/api/up_app_manage_service.dart';
import '../data/source/local/database/app_database.dart';

@module
abstract class AppModule {
  /// Application ID
  @Named('applicationId')
  @lazySingleton
  String get applicationId => 'your-app-id'; // TODO: 从配置文件读取

  /// Base URL
  @Named('baseUrl')
  @lazySingleton
  String get baseUrl => 'https://your-api-domain.com'; // TODO: 从配置文件读取

  /// Dio instance
  @lazySingleton
  Dio provideDio(@Named('baseUrl') String baseUrl) {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
      },
    ));

    // 添加拦截器（可选）
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));

    return dio;
  }

  /// SharedPreferences instance (异步初始化)
  @preResolve
  @lazySingleton
  Future<SharedPreferences> provideSharedPreferences() async {
    return await SharedPreferences.getInstance();
  }

  /// UpAppManageService
  @lazySingleton
  UpAppManageService provideUpAppManageService(
    Dio dio,
    @Named('baseUrl') String baseUrl,
  ) {
    return UpAppManageService(dio, baseUrl: baseUrl);
  }

  /// AppDatabase (Drift)
  @lazySingleton
  AppDatabase provideAppDatabase() {
    return AppDatabase();
  }
}
