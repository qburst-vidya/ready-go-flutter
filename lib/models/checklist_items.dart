import 'package:json_annotation/json_annotation.dart';
part 'checklist_items.g.dart';

@JsonSerializable()
class ChecklistItems {
  final int id;
  final String name;
  @JsonKey(name: "category_id")
  final int categoryId;
  final bool? selected;

  ChecklistItems({
    required this.id,
    required this.name,
    required this.categoryId,
    this.selected,
  });

  ChecklistItems copyWith({bool? selected}) {
    return ChecklistItems(
      id: id,
      name: name,
      categoryId: categoryId,
      selected: selected ?? this.selected,
    );
  }

  factory ChecklistItems.fromJson(Map<String, dynamic> json) =>
      _$ChecklistItemsFromJson(json);
  Map<String, dynamic> toJson() => _$ChecklistItemsToJson(this);
}
