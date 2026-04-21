// user_model.dart
import 'package:hive/hive.dart';
import 'package:mockmate/data/models/education_model.dart';
part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String email;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String targetRole;

  @HiveField(5)
  String designation;

  @HiveField(6)
  double experience;

  @HiveField(7)
  String experienceString; // Formatted display string (e.g., "2 years 6 months")

  @HiveField(8)
  String prepType; // Beginner, Intermediate, Advanced, Expert

  @HiveField(9)
  List<String> skills;

  @HiveField(10)
  List<String> weakAreas;

  @HiveField(11)
  DateTime createdAt;

  @HiveField(12)
  DateTime updatedAt;

  @HiveField(13)
  int totalInterviews;

  @HiveField(14)
  double averageScore;

  @HiveField(15)
  Map<String, double>? categoryScores;

  @HiveField(16)
  DateTime lastActive;

  @HiveField(17)
  bool isOnboarded;

  @HiveField(18)
  bool isActive;

  @HiveField(19)
  List<Education>? education;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.targetRole,
    required this.designation,
    required this.experience,
    required this.experienceString,
    required this.prepType,
    required this.skills,
    required this.weakAreas,
    required this.createdAt,
    required this.updatedAt,
    required this.totalInterviews,
    required this.averageScore,
    this.categoryScores,
    required this.lastActive,
    required this.isOnboarded,
    required this.isActive,
    this.education,
  });

  // Factory method to create a new user with default values
  factory UserModel.createNew({
    required String id,
    required String name,
    required String email,
    required String phone,
  }) {
    return UserModel(
      id: id,
      name: name,
      email: email,
      phone: phone,
      targetRole: '',
      designation: '',
      experience: 0,
      experienceString: 'Fresher',
      prepType: 'Beginner',
      skills: [],
      weakAreas: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      totalInterviews: 0,
      averageScore: 0,
      categoryScores: {},
      lastActive: DateTime.now(),
      isOnboarded: false,
      isActive: true,
      education: [],
    );
  }

  // Helper method to format experience from months
  static String formatExperience(int totalMonths) {
    final years = totalMonths ~/ 12;
    final months = totalMonths % 12;

    if (years == 0 && months == 0) return 'Fresher';
    if (years == 0) return '$months month${months > 1 ? 's' : ''}';
    if (months == 0) return '$years year${years > 1 ? 's' : ''}';
    return '$years year${years > 1 ? 's' : ''} $months month${months > 1 ? 's' : ''}';
  }

  // Helper method to format experience from years decimal
  static String formatExperienceFromDecimal(double yearsDecimal) {
    final years = yearsDecimal.floor();
    final months = ((yearsDecimal - years) * 12).round();

    if (years == 0 && months == 0) return 'Fresher';
    if (years == 0) return '$months month${months > 1 ? 's' : ''}';
    if (months == 0) return '$years year${years > 1 ? 's' : ''}';
    return '$years year${years > 1 ? 's' : ''} $months month${months > 1 ? 's' : ''}';
  }

  // Convert experience months to decimal years
  static double monthsToYears(int months) {
    return months / 12;
  }

  // Convert experience decimal years to months
  static int yearsToMonths(double years) {
    return (years * 12).round();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'targetRole': targetRole,
      'designation': designation,
      'experience': experience,
      'experienceString': experienceString,
      'prepType': prepType,
      'skills': skills,
      'weakAreas': weakAreas,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'totalInterviews': totalInterviews,
      'averageScore': averageScore,
      'categoryScores': categoryScores,
      'lastActive': lastActive.toIso8601String(),
      'isOnboarded': isOnboarded,
      'isActive': isActive,
      'education': education?.map((e) => e.toJson()).toList(),
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      targetRole: json['targetRole'] ?? '',
      designation: json['designation'] ?? '',
      experience: (json['experience'] ?? 0).toDouble(),
      experienceString: json['experienceString'] ?? 'Fresher',
      prepType: json['prepType'] ?? 'Beginner',
      skills: List<String>.from(json['skills'] ?? []),
      weakAreas: List<String>.from(json['weakAreas'] ?? []),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      totalInterviews: json['totalInterviews'] ?? 0,
      averageScore: (json['averageScore'] ?? 0).toDouble(),
      categoryScores: Map<String, double>.from(json['categoryScores'] ?? {}),
      lastActive: DateTime.parse(json['lastActive']),
      isOnboarded: json['isOnboarded'] ?? false,
      isActive: json['isActive'] ?? true,
      education: json['education'] != null
          ? (json['education'] as List).map((e) => Education.fromJson(e)).toList()
          : [],
    );
  }

  @override
  String toString() {
    return 'UserModel(name: $name, email: $email, role: $targetRole, experience: $experienceString)';
  }
}
