// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      id: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
      phone: fields[3] as String,
      targetRole: fields[4] as String,
      designation: fields[5] as String,
      experience: fields[6] as double,
      experienceString: fields[7] as String,
      prepType: fields[8] as String,
      skills: (fields[9] as List).cast<String>(),
      weakAreas: (fields[10] as List).cast<String>(),
      createdAt: fields[11] as DateTime,
      updatedAt: fields[12] as DateTime,
      totalInterviews: fields[13] as int,
      averageScore: fields[14] as double,
      categoryScores: (fields[15] as Map?)?.cast<String, double>(),
      lastActive: fields[16] as DateTime,
      isOnboarded: fields[17] as bool,
      isActive: fields[18] as bool,
      education: (fields[19] as List?)?.cast<Education>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(20)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.targetRole)
      ..writeByte(5)
      ..write(obj.designation)
      ..writeByte(6)
      ..write(obj.experience)
      ..writeByte(7)
      ..write(obj.experienceString)
      ..writeByte(8)
      ..write(obj.prepType)
      ..writeByte(9)
      ..write(obj.skills)
      ..writeByte(10)
      ..write(obj.weakAreas)
      ..writeByte(11)
      ..write(obj.createdAt)
      ..writeByte(12)
      ..write(obj.updatedAt)
      ..writeByte(13)
      ..write(obj.totalInterviews)
      ..writeByte(14)
      ..write(obj.averageScore)
      ..writeByte(15)
      ..write(obj.categoryScores)
      ..writeByte(16)
      ..write(obj.lastActive)
      ..writeByte(17)
      ..write(obj.isOnboarded)
      ..writeByte(18)
      ..write(obj.isActive)
      ..writeByte(19)
      ..write(obj.education);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
