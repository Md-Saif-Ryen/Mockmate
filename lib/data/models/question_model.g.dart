// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionModelAdapter extends TypeAdapter<QuestionModel> {
  @override
  final int typeId = 2;

  @override
  QuestionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionModel(
      id: fields[0] as String,
      question: fields[1] as String,
      role: fields[2] as String,
      category: fields[3] as String,
      difficulty: fields[4] as int,
      type: fields[5] as QuestionType,
      questionData: fields[6] as dynamic,
    );
  }

  @override
  void write(BinaryWriter writer, QuestionModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.question)
      ..writeByte(2)
      ..write(obj.role)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.difficulty)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.questionData);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class McqDataAdapter extends TypeAdapter<McqData> {
  @override
  final int typeId = 3;

  @override
  McqData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return McqData(
      options: (fields[0] as List).cast<String>(),
      correctOptionIndex: fields[1] as int,
      explanation: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, McqData obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.options)
      ..writeByte(1)
      ..write(obj.correctOptionIndex)
      ..writeByte(2)
      ..write(obj.explanation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is McqDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SubjectiveDataAdapter extends TypeAdapter<SubjectiveData> {
  @override
  final int typeId = 4;

  @override
  SubjectiveData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SubjectiveData(
      keywords: (fields[0] as List).cast<String>(),
      sampleAnswer: fields[1] as String,
      maxScore: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SubjectiveData obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.keywords)
      ..writeByte(1)
      ..write(obj.sampleAnswer)
      ..writeByte(2)
      ..write(obj.maxScore);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubjectiveDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DsaDataAdapter extends TypeAdapter<DsaData> {
  @override
  final int typeId = 5;

  @override
  DsaData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DsaData(
      problemStatement: fields[0] as String,
      examples: (fields[1] as List).cast<String>(),
      constraints: (fields[2] as List).cast<String>(),
      solutions: (fields[3] as List).cast<SolutionApproach>(),
      testCases: (fields[4] as List?)?.cast<TestCase>(),
    );
  }

  @override
  void write(BinaryWriter writer, DsaData obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.problemStatement)
      ..writeByte(1)
      ..write(obj.examples)
      ..writeByte(2)
      ..write(obj.constraints)
      ..writeByte(3)
      ..write(obj.solutions)
      ..writeByte(4)
      ..write(obj.testCases);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DsaDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SolutionApproachAdapter extends TypeAdapter<SolutionApproach> {
  @override
  final int typeId = 6;

  @override
  SolutionApproach read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SolutionApproach(
      name: fields[0] as String,
      approach: fields[1] as String,
      code: fields[2] as String,
      timeComplexity: fields[3] as String,
      spaceComplexity: fields[4] as String,
      difficulty: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SolutionApproach obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.approach)
      ..writeByte(2)
      ..write(obj.code)
      ..writeByte(3)
      ..write(obj.timeComplexity)
      ..writeByte(4)
      ..write(obj.spaceComplexity)
      ..writeByte(5)
      ..write(obj.difficulty);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SolutionApproachAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TestCaseAdapter extends TypeAdapter<TestCase> {
  @override
  final int typeId = 7;

  @override
  TestCase read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TestCase(
      input: fields[0] as String,
      expectedOutput: fields[1] as String,
      description: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TestCase obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.input)
      ..writeByte(1)
      ..write(obj.expectedOutput)
      ..writeByte(2)
      ..write(obj.description);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TestCaseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuestionTypeAdapter extends TypeAdapter<QuestionType> {
  @override
  final int typeId = 8;

  @override
  QuestionType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return QuestionType.mcq;
      case 1:
        return QuestionType.subjective;
      case 2:
        return QuestionType.dsa;
      default:
        return QuestionType.mcq;
    }
  }

  @override
  void write(BinaryWriter writer, QuestionType obj) {
    switch (obj) {
      case QuestionType.mcq:
        writer.writeByte(0);
        break;
      case QuestionType.subjective:
        writer.writeByte(1);
        break;
      case QuestionType.dsa:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
