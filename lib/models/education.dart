import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    this.id,
    required this.institution,
    required this.degree,
    required this.description,
    required this.startedAt,
    this.endedAt,
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String institution;
  final String degree;
  final String description;
  final String startedAt;

  @JsonKey(includeIfNull: false)
  final String? endedAt;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
