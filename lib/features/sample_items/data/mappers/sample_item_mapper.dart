import '../../domain/entities/sample_item.dart';
import '../models/sample_item_dto.dart';

extension SampleItemDtoMapper on SampleItemDto {
  SampleItem toEntity() {
    return SampleItem(
      id: id,
      title: title,
      summary: summary,
      isEnabled: isEnabled,
      updatedAt: updatedAt,
    );
  }
}
