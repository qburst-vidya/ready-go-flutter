import 'package:json_annotation/json_annotation.dart';

part 'category_list.g.dart';

@JsonSerializable()
class ResponseModel {
  final String message;
  @JsonKey(name: 'status_code')
  final int statusCode;
  final Data data;

  ResponseModel({
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  final List<Category> category;

  Data({required this.category});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Category {
  final int id;
  final String name;
  final String description;
  @JsonKey(name: 'last_used_at')
  final DateTime lastUsedAt;

  Category({
    required this.id,
    required this.name,
    required this.description,
    required this.lastUsedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}
