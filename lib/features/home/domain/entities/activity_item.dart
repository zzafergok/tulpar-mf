import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_item.freezed.dart';

@freezed
sealed class ActivityItem with _$ActivityItem {
  const factory ActivityItem({
    required String id,
    required String title,
    required String subtitle,
    required String timeAgo,
    required String iconKey,
  }) = _ActivityItem;
}
