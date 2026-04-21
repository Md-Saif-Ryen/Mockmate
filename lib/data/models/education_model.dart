import 'package:hive/hive.dart';

part 'education_model.g.dart';

@HiveType(typeId: 1)
class Education extends HiveObject {
  @HiveField(0)
  String degree;

  @HiveField(1)
  String university;

  @HiveField(2)
  String year;

  @HiveField(3)
  String? percentage;

  Education({
    required this.degree,
    required this.university,
    required this.year,
    this.percentage,
  });

  /// 🔥 TO JSON
  Map<String, dynamic> toJson() {
    return {
      'degree': degree,
      'university': university,
      'year': year,
      'percentage': percentage,
    };
  }

  /// 🔥 FROM JSON
  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json['degree'] ?? '',
      university: json['university'] ?? '',
      year: json['year'] ?? '',
      percentage: json['percentage'],
    );
  }
}