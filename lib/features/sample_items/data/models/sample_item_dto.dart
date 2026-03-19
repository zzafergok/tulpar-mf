import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_item_dto.freezed.dart';
part 'sample_item_dto.g.dart';

@freezed
sealed class SampleItemDto with _$SampleItemDto {
  const factory SampleItemDto({
    required String id,
    required String title,
    required String summary,
    required bool isEnabled,
    required DateTime updatedAt,
  }) = _SampleItemDto;

  factory SampleItemDto.fromJson(Map<String, dynamic> json) =>
      _$SampleItemDtoFromJson(json);
}
