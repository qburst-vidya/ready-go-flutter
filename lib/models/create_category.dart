import 'package:json_annotation/json_annotation.dart';

part 'create_category.g.dart';

@JsonSerializable()
class CreateCategory {
  final String name;
  final String description;
  @JsonKey(name: 'last_used_at')
  final DateTime lastUsedAt;

  CreateCategory({
    required this.name,
    required this.description,
    required this.lastUsedAt,
  });

  factory CreateCategory.fromJson(Map<String, dynamic> json) =>
      _$CreateCategoryFromJson(json);
  Map<String, dynamic> toJson() => _$CreateCategoryToJson(this);
}
