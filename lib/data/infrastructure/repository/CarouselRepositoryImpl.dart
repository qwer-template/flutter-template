import 'package:injectable/injectable.dart';

import '../../../domain/model/carousel.dart';
import '../../../domain/repository/carousel_repository.dart';
import '../../source/remote/api/up_app_manage_service.dart';
import '../../source/remote/dto/req/CarouselRequest.dart';
import '../mapper/carousel_mapper.dart';

/// 轮播图仓库实现
@LazySingleton(as: CarouselRepository)
class CarouselRepositoryImpl implements CarouselRepository {
  final UpAppManageService _upAppManageService;
  final String _applicationId;

  CarouselRepositoryImpl(
    this._upAppManageService,
    @Named('applicationId') this._applicationId,
  );

  @override
  Future<List<Carousel>> list(String moduleCode) async {
    try {
      final response = await _upAppManageService.getCarouselList(
        CarouselRequest(
          applicationId: _applicationId,
          moduleCode: moduleCode,
        ),
      );

      if (response.isSuccess && response.data != null && response.data!.isNotEmpty) {
        return CarouselMapper.toDomainList(response.data!);
      } else {
        throw Exception('获取轮播图失败: ${response.value}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
