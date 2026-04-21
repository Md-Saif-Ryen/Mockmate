import 'package:hive/hive.dart';
part 'user_profile.g.dart';
@HiveType(typeId: 100)
class UserProfile {
  @HiveField(0)
  String designation;

  @HiveField(1)
  int experience;

  @HiveField(2)
  String prepType;

  UserProfile({
    required this.designation,
    required this.experience,
    required this.prepType,
  });
}