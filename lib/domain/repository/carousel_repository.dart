import '../model/carousel.dart';

/// 轮播图仓库接口
abstract class CarouselRepository {
  /// 获取轮播图数据
  /// [moduleCode] 模块代码
  Future<List<Carousel>> list(String moduleCode);
}
