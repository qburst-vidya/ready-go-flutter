// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCategory _$CreateCategoryFromJson(Map<String, dynamic> json) =>
    CreateCategory(
      name: json['name'] as String,
      description: json['description'] as String,
      lastUsedAt: DateTime.parse(json['last_used_at'] as String),
    );

Map<String, dynamic> _$CreateCategoryToJson(CreateCategory instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'last_used_at': instance.lastUsedAt.toIso8601String(),
    };
