import '../../../domain/model/carousel.dart';
import '../../../domain/model/carousel_data_type.dart';
import '../../source/remote/dto/resp/CarouselResponse.dart';

/// 轮播图数据映射器
class CarouselMapper {
  /// 将 DTO 转换为领域模型
  static Carousel? toDomain(CarouselResponse dto) {
    if (dto.id == null || dto.title == null || dto.imageUrl == null) {
      return null;
    }

    return Carousel(
      id: dto.id!,
      title: dto.title!,
      description: dto.description,
      imageUrl: dto.imageUrl!,
      dataType: CarouselDataType.fromString(dto.dataType),
      content: dto.content,
    );
  }

  /// 将领域模型转换为 DTO
  static CarouselResponse toDto(Carousel domain) {
    return CarouselResponse(
      id: domain.id,
      title: domain.title,
      description: domain.description,
      imageUrl: domain.imageUrl,
      dataType: domain.dataType.toApiString(),
      content: domain.content,
    );
  }

  /// 批量转换 DTO 列表为领域模型列表
  static List<Carousel> toDomainList(List<CarouselResponse> dtoList) {
    return dtoList
        .map((dto) => toDomain(dto))
        .where((item) => item != null)
        .cast<Carousel>()
        .toList();
  }
}
