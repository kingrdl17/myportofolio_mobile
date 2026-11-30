import 'package:json_annotation/json_annotation.dart';

part 'post.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Post {
  const Post({
    this.id,
    required this.title,
    this.imageUrl,
    this.content = '',
    this.category = 'general',
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;

  @JsonKey(includeIfNull: false)
  final String? imageUrl;

  @JsonKey(defaultValue: '')
  final String content;

  @JsonKey(defaultValue: 'general')
  final String category;

  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);

  Map<String, dynamic> toJson() => _$PostToJson(this);
}
