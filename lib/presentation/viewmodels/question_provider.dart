// question_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../data/models/question_model.dart';
import '../../domain/engine/question_engine.dart';

/// 🔥 Engine Provider
final questionEngineProvider = Provider<QuestionEngine>((ref) {
  final box = Hive.box<QuestionModel>('questionBox');
  return QuestionEngine(box);
});

/// 🔥 State Provider
final questionListProvider =
StateNotifierProvider<QuestionNotifier, List<QuestionModel>>(
        (ref) {
      final engine = ref.watch(questionEngineProvider);
      return QuestionNotifier(engine);
    });

class QuestionNotifier
    extends StateNotifier<List<QuestionModel>> {
  final QuestionEngine engine;

  QuestionNotifier(this.engine) : super([]);

  void generate(String role) {
    state = engine.generate(role: role);
  }

  void clear() {
    state = [];
  }
}