import 'carousel_data_type.dart';

/// 轮播图领域模型
class Carousel {
  final String id;
  final String title;
  final String? description;
  final String imageUrl;
  final CarouselDataType dataType;
  final String? content;

  Carousel({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.dataType,
    this.content,
  });

  @override
  String toString() {
    return 'Carousel(id: $id, title: $title, dataType: $dataType)';
  }
}
