import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_item.freezed.dart';

@freezed
sealed class SampleItem with _$SampleItem {
  const factory SampleItem({
    required String id,
    required String title,
    required String summary,
    required bool isEnabled,
    required DateTime updatedAt,
  }) = _SampleItem;
}
