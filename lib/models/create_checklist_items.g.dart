// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_checklist_items.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateChecklistItems _$CreateChecklistItemsFromJson(
  Map<String, dynamic> json,
) => CreateChecklistItems(
  name: json['name'] as String,
  categoryId: (json['category_id'] as num).toInt(),
);

Map<String, dynamic> _$CreateChecklistItemsToJson(
  CreateChecklistItems instance,
) => <String, dynamic>{
  'name': instance.name,
  'category_id': instance.categoryId,
};
