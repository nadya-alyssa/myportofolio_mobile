import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

const Map<String, String> experienceCategories = {
  'internship': 'Internship',
  'research': 'Research',
  'volunteer': 'Volunteer',
  'part-time': 'Part-Time',
  'full-time': 'Full-Time',
  'freelance': 'Freelance',
};

/// Portfolio experience synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.description,
    required this.category,
    required this.startedAt,
    this.endedAt,
    this.thumbnail = '',
    this.id,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  final String category;
  @JsonKey(defaultValue: '')
  final String thumbnail;
  final String startedAt;
  final String? endedAt;

  String get categoryLabel => experienceCategories[category] ?? category;

  String get period {
    final end = (endedAt == null || endedAt!.isEmpty)
        ? 'On Going'
        : _dateOnly(endedAt!);
    return '${_dateOnly(startedAt)} - $end';
  }

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}

String _dateOnly(String value) =>
    value.length >= 10 ? value.substring(0, 10) : value;
