import 'package:json_annotation/json_annotation.dart';

part 'create_checklist_items.g.dart';

@JsonSerializable()
class CreateChecklistItems {
  final String name;
  @JsonKey(name: 'category_id')
  final int categoryId;

  CreateChecklistItems({
    required this.name,
    required this.categoryId,
  });

  factory CreateChecklistItems.fromJson(Map<String, dynamic> json) =>
      _$CreateChecklistItemsFromJson(json);
  Map<String, dynamic> toJson() => _$CreateChecklistItemsToJson(this);
}
