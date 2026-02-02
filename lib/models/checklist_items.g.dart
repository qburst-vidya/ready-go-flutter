// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist_items.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChecklistItems _$ChecklistItemsFromJson(Map<String, dynamic> json) =>
    ChecklistItems(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      categoryId: (json['category_id'] as num).toInt(),
      selected: json['selected'] as bool?,
    );

Map<String, dynamic> _$ChecklistItemsToJson(ChecklistItems instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category_id': instance.categoryId,
      'selected': instance.selected,
    };
