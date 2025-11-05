import 'package:injectable/injectable.dart';

import '../../model/carousel.dart';
import '../../repository/carousel_repository.dart';

/// 获取轮播图数据用例
@injectable
class GetCarouselListUseCase {
  final CarouselRepository _carouselRepository;

  GetCarouselListUseCase(this._carouselRepository);

  Future<List<Carousel>> call(String moduleCode) async {
    return await _carouselRepository.list(moduleCode);
  }
}
