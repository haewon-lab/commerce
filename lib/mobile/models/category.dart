import 'package:json_annotation/json_annotation.dart';

part 'category.g.dart';

@JsonSerializable()
class Category {
  @JsonKey(name: 'key')
  final String key;
  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'item_ids')
  final List<int> ids;

  factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryToJson(this);

  Category ({
    required this.key,
    required this.name,
    required this.ids
  });

  Category toEntity() {
    return Category(
      key: key,
      name : name,
      ids: ids,
    );
  }
}