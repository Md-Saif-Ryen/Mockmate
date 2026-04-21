// lib/screens/interview_screen.dart (Updated)

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockmate/data/models/question_model.dart';
import '../widgets/dsa_code_playground.dart';
import '../viewmodels/user_provider.dart';
import '../viewmodels/question_provider.dart';

class InterviewScreen extends ConsumerStatefulWidget {
  const InterviewScreen({super.key});

  @override
  ConsumerState<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends ConsumerState<InterviewScreen> {
  int index = 0;
  final TextEditingController _textController = TextEditingController();
  int? _selectedMcqOption;
  String? _dsaSolutionCode;
  int _selectedSolutionIndex = 0;
  bool _isGenerating = true;

  // Store DSA answers separately
  final Map<int, String> _dsaAnswers = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _generateQuestions();
    });
  }

  void _generateQuestions() {
    final user = ref.read(userProvider);
    if (user != null) {
      final notifier = ref.read(questionListProvider.notifier);
      notifier.generate(user.targetRole);
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          setState(() => _isGenerating = false);
        }
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final questions = ref.watch(questionListProvider);

    if (_isGenerating || questions.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text("Loading questions..."),
            ],
          ),
        ),
      );
    }

    if (index >= questions.length) {
      index = questions.length - 1;
    }

    final q = questions[index];

    return Scaffold(
      appBar: AppBar(
        title: Text("Question ${index + 1}/${questions.length}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => _showHelp(q as QuestionModel),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question Text
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                q.question,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Question Type Specific UI
            _buildQuestionUI(q as QuestionModel),

            const SizedBox(height: 20),

            // Navigation Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (index > 0)
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        index--;
                        _resetAnswers();
                      });
                    },
                    child: const Text("Previous"),
                  ),
                ElevatedButton(
                  onPressed: () {
                    _saveAnswer(q as QuestionModel);
                    if (index < questions.length - 1) {
                      setState(() {
                        index++;
                        _resetAnswers();
                      });
                    } else {
                      _finish(context);
                    }
                  },
                  child: Text(
                    index == questions.length - 1 ? "Finish" : "Next",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionUI(QuestionModel q) {
    switch (q.type) {
      case QuestionType.mcq:
        final mcqData = q.questionData as McqData;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select the correct option:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...mcqData.options.asMap().entries.map((entry) {
              int idx = entry.key;
              String option = entry.value;
              return RadioListTile<int>(
                title: Text(option),
                value: idx,
                groupValue: _selectedMcqOption,
                onChanged: (value) {
                  setState(() {
                    _selectedMcqOption = value;
                  });
                },
              );
            }),
          ],
        );

      case QuestionType.subjective:
        final subData = q.questionData as SubjectiveData;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Answer:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _textController,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: "Type your answer here...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                helperText: "Keywords: ${subData.keywords.join(', ')}",
              ),
            ),
          ],
        );
      case QuestionType.dsa:
        final dsaData = q.questionData as DsaData;

        // ✅ Directly use testCases from JSON - NO hardcoding!
        return DSACodePlayground(
          problemData: dsaData,
          testCases: dsaData.testCases??[],  // ✅ Dynamically from JSON
          onScoreUpdate: (score) {
            // Store score for this question
            // _dsaScores[index] = score;
            print("Question ${index + 1} (${q.question}) Score: $score");
            print("Test Cases: ${dsaData.testCases?.length} cases loaded");
          },
        );
    }
  }

  void _resetAnswers() {
    _textController.clear();
    _selectedMcqOption = null;
    _selectedSolutionIndex = 0;
  }

  void _saveAnswer(QuestionModel q) {
    switch (q.type) {
      case QuestionType.mcq:
        print("MCQ Answer: $_selectedMcqOption");
        break;
      case QuestionType.subjective:
        print("Subjective Answer: ${_textController.text}");
        break;
      case QuestionType.dsa:
      // DSA answers are saved within the DSACodePlayground
        print("DSA Solution saved");
        break;
    }
  }

  void _showHelp(QuestionModel q) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Help"),
        content: Text(
          q.type == QuestionType.mcq
              ? "Select the correct option from the choices below."
              : q.type == QuestionType.subjective
              ? "Provide a detailed answer. Include relevant keywords for better scoring."
              : "Write your solution code, run tests to verify, and move to next question.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Got it"),
          ),
        ],
      ),
    );
  }

  void _finish(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Completed 🎉"),
        content: const Text("Interview Finished! Your answers have been saved."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}