// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SampleItemDto _$SampleItemDtoFromJson(Map<String, dynamic> json) =>
    _SampleItemDto(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      isEnabled: json['isEnabled'] as bool,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$SampleItemDtoToJson(_SampleItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'summary': instance.summary,
      'isEnabled': instance.isEnabled,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
