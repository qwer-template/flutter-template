import '../../../domain/model/agreement_detail.dart';
import '../../source/remote/dto/resp/AgreementDetailResponse.dart';

/// 协议数据映射器
class AgreementMapper {
  /// 将 DTO 转换为领域模型
  static AgreementDetail? toDomain(AgreementDetailResponse dto) {
    if (dto.code == null || dto.title == null || dto.content == null) {
      return null;
    }

    return AgreementDetail(
      code: dto.code!,
      title: dto.title!,
      content: dto.content!,
      version: dto.version,
      updateTime: dto.updateTime != null
          ? DateTime.tryParse(dto.updateTime!)
          : null,
    );
  }

  /// 将领域模型转换为 DTO
  static AgreementDetailResponse toDto(AgreementDetail domain) {
    return AgreementDetailResponse(
      code: domain.code,
      title: domain.title,
      content: domain.content,
      version: domain.version,
      updateTime: domain.updateTime?.toIso8601String(),
    );
  }
}
