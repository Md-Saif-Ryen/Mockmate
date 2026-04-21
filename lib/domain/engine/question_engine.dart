import 'dart:math';
import 'package:hive/hive.dart';
import '../../data/models/question_model.dart';

class QuestionEngine {
  final Box<QuestionModel> box;

  QuestionEngine(this.box);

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
  List<QuestionModel> generate({
    required String role,
    int total = 10,
  }) {
    final roleQuestions =
    box.values.where((q) => q.role == role).toList();

    List<QuestionModel> dsaQuestions = [];

    if (technicalRoles.contains(role)) {
      dsaQuestions = box.values
          .where((q) => q.role == 'common' && q.type == QuestionType.dsa)
          .toList();
    }

    final all = [...roleQuestions, ...dsaQuestions];

    if (all.isEmpty) return [];

    final dsa = all.where((q) => q.type == QuestionType.dsa).toList();
    final nonDsa = all.where((q) => q.type != QuestionType.dsa).toList();

    List<QuestionModel> selected = [];

    if (technicalRoles.contains(role)) {
      selected.addAll(_pick(dsa, (total * 0.3).round()));
      selected.addAll(_pick(nonDsa, (total * 0.7).round()));
    } else {
      selected.addAll(_pick(nonDsa, total));
    }

    selected.shuffle();
    return selected.take(total).toList();
  }

  List<QuestionModel> _pick(List<QuestionModel> list, int count) {
    if (list.isEmpty) return [];
    list.shuffle();
    return list.take(min(count, list.length)).toList();
  }
}