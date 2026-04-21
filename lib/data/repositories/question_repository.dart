// lib/data/repositories/question_repository.dart

import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/question_model.dart';

class QuestionRepository {

  Future<List<QuestionModel>> loadQuestions() async {
    final String jsonString = await rootBundle.loadString('assets/questions/common/dsa_questions.json');
    final List<dynamic> jsonList = json.decode(jsonString);

    return jsonList.map((json) => _parseQuestion(json)).toList();
  }

  QuestionModel _parseQuestion(Map<String, dynamic> json) {
    final questionData = json['questionData'];

    // Parse test cases from JSON
    final testCases = (questionData['testCases'] as List).map((tc) => TestCase(
      input: tc['input'],
      expectedOutput: tc['expectedOutput'],
      description: tc['description'],
    )).toList();

    // Parse solutions
    final solutions = (questionData['solutions'] as List).map((sol) => SolutionApproach(
      name: sol['name'],
      approach: sol['approach'],
      code: sol['code'],
      timeComplexity: sol['timeComplexity'],
      spaceComplexity: sol['spaceComplexity'],
      difficulty: sol['difficulty'],
    )).toList();

    // Create DsaData with test cases
    final dsaData = DsaData(
      problemStatement: questionData['problemStatement'],
      examples: List<String>.from(questionData['examples']),
      constraints: List<String>.from(questionData['constraints']),
      solutions: solutions,
      testCases: testCases,  // ✅ Dynamic test cases from JSON
    );

    return QuestionModel(
      id: json['id'],
      question: json['question'],
      role: json['role'],
      category: json['category'],
      difficulty: json['difficulty'],
      type: _parseQuestionType(json['type']),
      questionData: dsaData,
    );
  }

  QuestionType _parseQuestionType(String type) {
    switch (type) {
      case 'mcq': return QuestionType.mcq;
      case 'subjective': return QuestionType.subjective;
      case 'dsa': return QuestionType.dsa;
      default: return QuestionType.dsa;
    }
  }
}