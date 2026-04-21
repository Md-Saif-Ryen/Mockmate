import 'package:hive/hive.dart';
part 'question_model.g.dart';

@HiveType(typeId: 8) // ⚠️ UNIQUE ID
enum QuestionType {
  @HiveField(0)
  mcq,

  @HiveField(1)
  subjective,

  @HiveField(2)
  dsa,
}

@HiveType(typeId: 2)
class QuestionModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String question;

  @HiveField(2)
  String role;

  @HiveField(3)
  String category;

  @HiveField(4)
  int difficulty;

  @HiveField(5)
  QuestionType type;

  @HiveField(6)
  dynamic questionData;

  QuestionModel({
    required this.id,
    required this.question,
    required this.role,
    required this.category,
    required this.difficulty,
    required this.type,
    required this.questionData,
  });
}

@HiveType(typeId: 3)
class McqData {
  @HiveField(0)
  List<String> options;

  @HiveField(1)
  int correctOptionIndex;

  @HiveField(2)
  String explanation;

  McqData({
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
  });
}

@HiveType(typeId: 4)
class SubjectiveData {
  @HiveField(0)
  List<String> keywords;

  @HiveField(1)
  String sampleAnswer;

  @HiveField(2)
  int maxScore;

  SubjectiveData({
    required this.keywords,
    required this.sampleAnswer,
    this.maxScore = 10,
  });
}




@HiveType(typeId: 5)
class DsaData {
  @HiveField(0)
  String problemStatement;

  @HiveField(1)
  List<String> examples;

  @HiveField(2)
  List<String> constraints;

  @HiveField(3)
  List<SolutionApproach> solutions;

  @HiveField(4)  // testCases field
  List<TestCase>? testCases;  // ✅ Made nullable

  DsaData({
    required this.problemStatement,
    required this.examples,
    required this.constraints,
    required this.solutions,
    List<TestCase>? testCases,  // ✅ Made optional
  }) : testCases = testCases ?? [];  // ✅ Default to empty list
}

@HiveType(typeId: 6)
class SolutionApproach {
  @HiveField(0)
  String name;

  @HiveField(1)
  String approach;

  @HiveField(2)
  String code;

  @HiveField(3)
  String timeComplexity;

  @HiveField(4)
  String spaceComplexity;

  @HiveField(5)
  int difficulty;

  SolutionApproach({
    required this.name,
    required this.approach,
    required this.code,
    required this.timeComplexity,
    required this.spaceComplexity,
    required this.difficulty,
  });
}

// ✅ TestCase Model (Already defined, but ensure it's here)
@HiveType(typeId: 7)
class TestCase {
  @HiveField(0)
  String input;

  @HiveField(1)
  String expectedOutput;

  @HiveField(2)
  String description;

  TestCase({
    required this.input,
    required this.expectedOutput,
    required this.description,
  });
}
