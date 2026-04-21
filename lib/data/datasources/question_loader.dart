import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import '../models/question_model.dart';

class QuestionLoader {
  // Define which roles get DSA questions
  static const Set<String> technicalRoles = {
    'Frontend Developer',
    'Backend Developer',
    'Full Stack Developer',
    'Mobile Developer (Flutter)',
    'Mobile Developer (React Native)',
    'iOS Developer',
    'Android Developer',
    'DevOps Engineer',
    'Cloud Architect',
    'Data Scientist',
    'Machine Learning Engineer',
    'QA Engineer',
    'Software Architect',
    'Technical Lead',
    'Engineering Manager',
    'System Administrator',
    'Security Engineer',
    'Database Administrator',
  };

  // Define role to category mapping for role-specific questions
  static const Map<String, String> roleToCategory = {
    'Frontend Developer': 'frontend',
    'Backend Developer': 'backend',
    'Full Stack Developer': 'fullstack',
    'Mobile Developer (Flutter)': 'mobile_flutter',
    'Mobile Developer (React Native)': 'mobile_react',
    'iOS Developer': 'ios',
    'Android Developer': 'android',
    'DevOps Engineer': 'devops',
    'Cloud Architect': 'cloud',
    'Data Scientist': 'data_science',
    'Machine Learning Engineer': 'ml',
    'UI/UX Designer': 'design',
    'Product Designer': 'design',
    'Product Manager': 'product',
    'Project Manager': 'management',
    'Scrum Master': 'management',
    'QA Engineer': 'qa',
    'Software Architect': 'architecture',
    'Technical Lead': 'leadership',
    'Engineering Manager': 'management',
    'System Administrator': 'sysadmin',
    'Security Engineer': 'security',
    'Database Administrator': 'dba',
    'Business Analyst': 'ba',
    'Technical Writer': 'writing',
  };

  static Future<void> loadAllQuestions() async {
    final box = Hive.box<QuestionModel>('questionBox');

    // Clear existing data
    await box.clear();

    // Load common DSA questions (will be used for technical roles only)
    await _loadCommonDSAQuestions(box);

    // Load role-specific questions for each role
    for (var role in roleToCategory.keys) {
      print("printing the role by category question $role");
      await _loadRoleSpecificQuestions(role, box);
    }
    // Load role-specific questions for each role
    // // for (var role in roleToCategory.keys) {
    //   await _loadRoleSpecificQuestions('devops', box);
    // // }

    // Load non-technical role questions
    await _loadNonTechnicalQuestions(box);

    print('✅ Total questions loaded: ${box.length}');
    _printStatistics(box);
  }

  // Load DSA questions (common for all technical roles)
  static Future<void> _loadCommonDSAQuestions(Box<QuestionModel> box) async {
    try {
      final jsonString = await rootBundle.loadString('assets/questions/common/dsa_questions.json');
    print("Printing the jsonString question ${jsonString.length}");
      final List<dynamic> jsonList = json.decode(jsonString);
print("printing the jsonList ${jsonList.length}");
      int count = 0;
      for (var json in jsonList) {
        try {
          final question = _parseDSAQuestion(json);
          print("printing the questions ${question.question}");
          await box.put(question.id, question);
          count++;
        } catch (e) {
          print('❌ Error parsing DSA question ${json['id']}: $e');
        }
      }
      print('📚 Loaded $count common DSA questions');
    } catch (e) {
      print('⚠️ No DSA questions found: $e');
    }
  }

  // Load role-specific questions
  static Future<void> _loadRoleSpecificQuestions(String role, Box<QuestionModel> box) async {
    print("printRoleToCategory ${roleToCategory[role]}");
    final category = roleToCategory[role];
    print("printinig the catorgeadfafasdfa $role $category");
    if (category == null) return;
 print("prininaasfasf");
    // Try to load MCQ questions for this role
    await _loadQuestionsByType(role, category, 'mcq', box);

    // Try to load Subjective questions for this role
    await _loadQuestionsByType(role, category, 'subjective', box);
  }

  // Load questions by type
  static Future<void> _loadQuestionsByType(
      String role,
      String category,
      String type,
      Box<QuestionModel> box
      ) async {
    try {
      final fileName = 'assets/questions/technical/${category}_question/${category}_${type}.json';
      final jsonString = await rootBundle.loadString(fileName);
      final List<dynamic> jsonList = json.decode(jsonString);

      int count = 0;
      for (var json in jsonList) {
        try {
          final question = _parseQuestion(json, role);
          await box.put(question.id, question);
          count++;
        } catch (e) {
          print('❌ Error parsing $type question for $role: $e');
        }
      }
      if (count > 0) {
        print('✅ Loaded $count $type questions for $role');
      }
    } catch (e) {
      // File doesn't exist - that's fine
      print('ℹ️ No $type questions found for $role');
    }
  }

  // Load non-technical role questions
  static Future<void> _loadNonTechnicalQuestions(Box<QuestionModel> box) async {
    final nonTechnicalCategories = ['design', 'product', 'management', 'ba', 'writing'];

    for (var category in nonTechnicalCategories) {
      await _loadNonTechnicalCategory(category, box);
    }
  }

  static Future<void> _loadNonTechnicalCategory(String category, Box<QuestionModel> box) async {
    // Load MCQ for this category
    try {
      final mcqString = await rootBundle.loadString('assets/questions/non_technical/${category}_mcq.json');
      final List<dynamic> mcqList = json.decode(mcqString);

      for (var json in mcqList) {
        final question = _parseQuestion(json, json['role']);
        await box.put(question.id, question);
      }
      print('✅ Loaded ${mcqList.length} MCQ questions for $category');
    } catch (e) {
      // No MCQ for this category
    }

    // Load Subjective for this category
    try {
      final subString = await rootBundle.loadString('assets/questions/non_technical/${category}_subjective.json');
      final List<dynamic> subList = json.decode(subString);

      for (var json in subList) {
        final question = _parseQuestion(json, json['role']);
        await box.put(question.id, question);
      }
      print('✅ Loaded ${subList.length} Subjective questions for $category');
    } catch (e) {
      // No Subjective for this category
    }
  }

  // Parse regular questions (MCQ/Subjective)
  static QuestionModel _parseQuestion(Map<String, dynamic> json, String role) {
    final type = json['type'] as String;

    switch (type) {
      case 'mcq':
        final data = json['questionData'] as Map<String, dynamic>;
        return QuestionModel(
          id: json['id'],
          question: json['question'],
          role: role,
          category: json['category'],
          difficulty: json['difficulty'],
          type: QuestionType.mcq,
          questionData: McqData(
            options: List<String>.from(data['options']),
            correctOptionIndex: data['correctOptionIndex'],
            explanation: data['explanation'],
          ),
        );

      case 'subjective':
        final data = json['questionData'] as Map<String, dynamic>;
        return QuestionModel(
          id: json['id'],
          question: json['question'],
          role: role,
          category: json['category'],
          difficulty: json['difficulty'],
          type: QuestionType.subjective,
          questionData: SubjectiveData(
            keywords: List<String>.from(data['keywords']),
            sampleAnswer: data['sampleAnswer'],
            maxScore: data['maxScore'] ?? 10,
          ),
        );

      default:
        throw Exception('Unknown question type: $type');
    }
  }

  // Parse DSA questions
  static QuestionModel _parseDSAQuestion(Map<String, dynamic> json) {
    final data = json['questionData'] as Map<String, dynamic>;
    final solutionsList = data['solutions'] as List;

    final solutions = solutionsList.map((s) => SolutionApproach(
      name: s['name'],
      approach: s['approach'],
      code: s['code'],
      timeComplexity: s['timeComplexity'],
      spaceComplexity: s['spaceComplexity'],
      difficulty: s['difficulty'],
    )).toList();

    return QuestionModel(
      id: json['id'],
      question: json['question'],
      role: 'common',
      category: json['category'],
      difficulty: json['difficulty'],
      type: QuestionType.dsa,
      questionData: DsaData(
        problemStatement: data['problemStatement'],
        examples: List<String>.from(data['examples']),
        constraints: List<String>.from(data['constraints']),
        solutions: solutions,
        testCases: data['testCases'] != null
            ? (data['testCases'] as List).map((tc) => TestCase(
          input: tc['input'] ?? '',
          expectedOutput: tc['expectedOutput'] ?? '',
          description: tc['description'] ?? '',
        )).toList()
            : [],  // ✅ Empty list as fallback
      ),
    );
  }

  // Print statistics for debugging
  static void _printStatistics(Box<QuestionModel> box) {
    final allQuestions = box.values.toList();
    final byRole = <String, int>{};
    final byType = <QuestionType, int>{};

    for (var q in allQuestions) {
      byRole[q.role] = (byRole[q.role] ?? 0) + 1;
      byType[q.type] = (byType[q.type] ?? 0) + 1;
    }

    print('\n📊 Question Statistics:');
    print('Total: ${allQuestions.length}');
    print('\nBy Type:');
    byType.forEach((type, count) {
      print('  $type: $count');
    });
    print('\nBy Role (sample):');
    byRole.forEach((role, count) {
      if (count > 5) print('  $role: $count');
    });
  }
}