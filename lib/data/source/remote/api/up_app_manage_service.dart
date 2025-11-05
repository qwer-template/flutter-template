import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../dto/base/RespBody.dart';
import '../dto/req/AgreementDetailRequest.dart';
import '../dto/req/CarouselRequest.dart';
import '../dto/req/CheckVersionRequest.dart';
import '../dto/req/FeedbackCreateRequest.dart';
import '../dto/req/ApplicationConfigDetailRequest.dart';
import '../dto/req/CustomApiDetailRequest.dart';
import '../dto/resp/AgreementDetailResponse.dart';
import '../dto/resp/CarouselResponse.dart';
import '../dto/resp/CheckVersionResponse.dart';
import '../dto/resp/ApplicationConfigDetailResponse.dart';
import '../dto/resp/CustomApiDetailResponse.dart';

part 'up_app_manage_service.g.dart';

/// UP应用管理服务接口
/// 基础路径: up-app-manage/api/v1
@RestApi()
abstract class UpAppManageService {
  factory UpAppManageService(Dio dio, {String? baseUrl}) = _UpAppManageService;

  /// 获取协议详情（用户协议、隐私政策等）
  @POST("/up-app-manage/api/v1/agreement/detail")
  Future<RespBody<AgreementDetailResponse>> getAgreementDetail(
    @Body() AgreementDetailRequest request,
  );

  /// 检查版本更新
  @POST("/up-app-manage/api/v1/androidVersion/checkVersion")
  Future<RespBody<CheckVersionResponse>> checkVersion(
    @Body() CheckVersionRequest request,
  );

  /// 获取轮播图列表
  @POST("/up-app-manage/api/v1/carousel/list")
  Future<RespBody<List<CarouselResponse>>> getCarouselList(
    @Body() CarouselRequest request,
  );

  /// 创建用户反馈
  @POST("/up-app-manage/api/v1/feedback/create")
  Future<RespBody<bool>> createFeedback(
    @Body() FeedbackCreateRequest request,
  );

  /// 获取应用配置详情
  @POST("/up-app-manage/api/v1/applicationConfig/detail")
  Future<RespBody<ApplicationConfigDetailResponse>> getApplicationConfigDetail(
    @Body() ApplicationConfigDetailRequest request,
  );

  /// 获取自定义API详情
  @POST("/up-app-manage/api/v1/customApi/detail")
  Future<RespBody<CustomApiDetailResponse>> getCustomApiDetail(
    @Body() CustomApiDetailRequest request,
  );
}
