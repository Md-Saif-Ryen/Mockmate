// lib/presentation/widgets/dsa_code_playground.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mockmate/data/datasources/dsa_execution_service.dart';
import 'package:mockmate/data/models/question_model.dart' hide ExecutionResult;
import 'package:mockmate/data/models/execution_result.dart';

class DSACodePlayground extends StatefulWidget {
  final DsaData problemData;
  final List<TestCase> testCases;
  final Function(int score)? onScoreUpdate; // Callback for score update

  const DSACodePlayground({
    super.key,
    required this.problemData,
    required this.testCases,
    this.onScoreUpdate,
  });

  @override
  State<DSACodePlayground> createState() => _DSACodePlaygroundState();
}

class _DSACodePlaygroundState extends State<DSACodePlayground> {
  final TextEditingController _codeController = TextEditingController();
  int _selectedSolutionIndex = 0;
  List<ExecutionResult> _testResults = [];
  bool _isExecuting = false;
  String _consoleOutput = '';

  // New: Track user interaction
  bool _hasUsedHint = false;
  bool _hasViewedFullCode = false;
  bool _hasSolved = false;
  int _earnedScore = 0;

  // New: Store original user code (without hints)
  String _originalUserCode = '';
  bool _isShowingHint = false;
  bool _isShowingFullCode = false;

  @override
  void initState() {
    super.initState();
    _codeController.text = '';
    _originalUserCode = '';

    // ✅ Validate test cases
    if (widget.testCases.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('⚠️ No test cases found for this problem!'),
            backgroundColor: Colors.orange,
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildScoreIndicator(),
        const SizedBox(height: 8),
        _buildProblemStatement(),
        const SizedBox(height: 16),
        _buildInfoTabs(),
        const SizedBox(height: 16),

        // ✅ New: Show test cases summary
        _buildTestCasesSummary(),
        const SizedBox(height: 16),

        _buildSolutionSelector(),
        const SizedBox(height: 16),
        _buildCodeEditor(),
        const SizedBox(height: 16),
        _buildTestControls(),
        const SizedBox(height: 16),
        if (_testResults.isNotEmpty) _buildTestResults(),
        if (_consoleOutput.isNotEmpty) _buildConsoleOutput(),
      ],
    );
  }

  // ✅ New method to display test cases from JSON
  Widget _buildTestCasesSummary() {
    return Card(
      color: Colors.purple.shade50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bug_report, color: Colors.purple.shade700, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Test Cases (${widget.testCases.length})',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...widget.testCases.asMap().entries.map((entry) {
              final idx = entry.key;
              final tc = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.purple.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          '${idx + 1}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple.shade800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tc.description,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                          ),
                          Text(
                            'Input: ${tc.input}',
                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
  Widget _buildScoreIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _earnedScore >= 20 ? Colors.green.shade100 : Colors.orange.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _earnedScore >= 20 ? Icons.emoji_events : Icons.star,
            size: 20,
            color: _earnedScore >= 20 ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 8),
          Text(
            'Score: $_earnedScore/20',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: _earnedScore >= 20 ? Colors.green.shade800 : Colors.orange.shade800,
            ),
          ),
          if (_hasUsedHint) ...[
            const SizedBox(width: 8),
            const Icon(Icons.visibility, size: 16, color: Colors.grey),
            const Text('Hint Used', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
          if (_hasViewedFullCode) ...[
            const SizedBox(width: 8),
            const Icon(Icons.code_off, size: 16, color: Colors.red),
            const Text('Full Code Viewed', style: TextStyle(fontSize: 12, color: Colors.red)),
          ],
        ],
      ),
    );
  }

  Widget _buildProblemStatement() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.code, color: Colors.blue.shade700),
              const SizedBox(width: 8),
              Text(
                'Problem Statement',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.blue.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.problemData.problemStatement,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTabs() {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: '📝 Examples'),
              Tab(text: '⚠️ Constraints'),
            ],
          ),
          SizedBox(
            height: 150,
            child: TabBarView(
              children: [
                // Examples Tab
                ListView.builder(
                  itemCount: widget.problemData.examples.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Card(
                        child: ListTile(
                          leading: Icon(Icons.earbuds, color: Colors.green),
                          title: Text(
                            widget.problemData.examples[index],
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                // Constraints Tab
                ListView.builder(
                  itemCount: widget.problemData.constraints.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Card(
                        child: ListTile(
                          leading: Icon(Icons.warning, color: Colors.orange),
                          title: Text(
                            widget.problemData.constraints[index],
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSolutionSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '💡 Need Help?',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            // Hint Button - Shows approach only, not code
            ActionChip(
              avatar: const Icon(Icons.lightbulb_outline, size: 16),
              label: const Text('Get Hint (10 points)'),
              onPressed: _hasUsedHint ? null : _showHint,
              backgroundColor: Colors.amber.shade100,
            ),
            // Full Solution Button - Shows complete code
            ActionChip(
              avatar: const Icon(Icons.code, size: 16),
              label: const Text('View Full Code (0 points)'),
              onPressed: _hasViewedFullCode ? null : _showFullCode,
              backgroundColor: Colors.grey.shade200,
            ),
          ],
        ),

        // Show hint dialog if hint is active
        if (_isShowingHint) _buildHintDialog(),

        // Show full code dialog if active
        if (_isShowingFullCode) _buildFullCodeDialog(),

        const SizedBox(height: 8),

        // Show selected solution approach (only if hint used)
        if (_hasUsedHint && !_isShowingHint)
          Card(
            color: Colors.amber.shade50,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.amber.shade700, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        'Hint: ${widget.problemData.solutions[_selectedSolutionIndex].name} Approach',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber.shade800),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.problemData.solutions[_selectedSolutionIndex].approach,
                    style: const TextStyle(height: 1.5),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Chip(
                        label: Text(
                          'Time: ${widget.problemData.solutions[_selectedSolutionIndex].timeComplexity}',
                        ),
                        backgroundColor: Colors.blue.shade100,
                      ),
                      const SizedBox(width: 8),
                      Chip(
                        label: Text(
                          'Space: ${widget.problemData.solutions[_selectedSolutionIndex].spaceComplexity}',
                        ),
                        backgroundColor: Colors.green.shade100,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHintDialog() {
    return Card(
      margin: const EdgeInsets.only(top: 8),
      color: Colors.amber.shade50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb, color: Colors.amber.shade700),
                const SizedBox(width: 8),
                Text(
                  'Hint: ${widget.problemData.solutions[_selectedSolutionIndex].name}',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber.shade800),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isShowingHint = false;
                      _hasUsedHint = true;
                      _earnedScore = 10;
                      widget.onScoreUpdate?.call(10);
                    });
                  },
                  child: const Text('Got it!'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(widget.problemData.solutions[_selectedSolutionIndex].approach),
            const SizedBox(height: 8),
            Text(
              '⏱️ ${widget.problemData.solutions[_selectedSolutionIndex].timeComplexity} | 💾 ${widget.problemData.solutions[_selectedSolutionIndex].spaceComplexity}',
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullCodeDialog() {
    return Card(
      margin: const EdgeInsets.only(top: 8),
      color: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.code, color: Colors.grey.shade700),
                const SizedBox(width: 8),
                Text(
                  'Full Solution Code',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isShowingFullCode = false;
                      _hasViewedFullCode = true;
                      _earnedScore = 0;
                      // Optionally fill the code
                      _codeController.text = widget.problemData.solutions[_selectedSolutionIndex].code;
                      widget.onScoreUpdate?.call(0);
                    });
                  },
                  child: const Text('Use This Code'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                widget.problemData.solutions[_selectedSolutionIndex].code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeEditor() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.edit, size: 20),
            const SizedBox(width: 8),
            const Text(
              'Your Solution',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.content_copy),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: _codeController.text));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Code copied!')),
                );
              },
              tooltip: 'Copy code',
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: _codeController,
            maxLines: 15,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 13,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(12),
              hintText: 'Write your solution here...\n\nExample:\nList<int> twoSum(List<int> nums, int target) {\n  // Your code here\n  return [];\n}',
              hintStyle: TextStyle(color: Colors.grey.shade400),
            ),
            onChanged: (value) {
              // Track original user code
              if (_originalUserCode.isEmpty && value.isNotEmpty) {
                _originalUserCode = value;
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTestControls() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _isExecuting ? null : _runAllTests,
            icon: _isExecuting
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Icon(Icons.play_arrow),
            label: Text(_isExecuting ? 'Running...' : 'Run Tests'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _resetCode,
            icon: const Icon(Icons.refresh),
            label: const Text('Reset'),
          ),
        ),
      ],
    );
  }

  Widget _buildTestResults() {
    final passedCount = _testResults.where((r) => r.passed).length;
    final totalCount = _testResults.length;
    final allPassed = passedCount == totalCount && totalCount > 0;

    // Update score if all tests passed and not already solved
    if (allPassed && !_hasSolved && !_hasViewedFullCode) {
      _hasSolved = true;
      if (!_hasUsedHint) {
        _earnedScore = 20;
        widget.onScoreUpdate?.call(20);
      } else if (_hasUsedHint && !_hasViewedFullCode) {
        _earnedScore = 10;
        widget.onScoreUpdate?.call(10);
      } else {
        _earnedScore = 0;
        widget.onScoreUpdate?.call(0);
      }

      // Show success message
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('🎉 Great! You earned $_earnedScore points!'),
            backgroundColor: Colors.green,
          ),
        );
      });
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  allPassed ? Icons.check_circle : Icons.warning,
                  color: allPassed ? Colors.green : Colors.orange,
                ),
                const SizedBox(width: 8),
                Text(
                  'Test Results: $passedCount/$totalCount Passed',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (allPassed && !_hasViewedFullCode)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Chip(
                      label: Text('+$_earnedScore pts'),
                      backgroundColor: Colors.green.shade100,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            ..._testResults.asMap().entries.map((entry) {
              final idx = entry.key;
              final result = entry.value;
              return _buildSingleTestResult(idx + 1, result);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSingleTestResult(int testNum, ExecutionResult result) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: result.passed ? Colors.green.shade50 : Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: result.passed ? Colors.green.shade200 : Colors.red.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                result.passed ? Icons.check_circle : Icons.cancel,
                size: 16,
                color: result.passed ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 8),
              Text(
                'Test $testNum',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (result.executionTime > 0)
                Text(
                  '${result.executionTime}ms',
                  style: const TextStyle(fontSize: 12),
                ),
            ],
          ),
          const SizedBox(height: 4),
          if (!result.passed) ...[
            Text(
              'Expected: ${result.expected}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              'Got: ${result.output}',
              style: const TextStyle(fontSize: 12, color: Colors.red),
            ),
          ],
          if (result.error.isNotEmpty)
            Text(
              'Error: ${result.error}',
              style: const TextStyle(fontSize: 12, color: Colors.red),
            ),
        ],
      ),
    );
  }

  Widget _buildConsoleOutput() {
    return Card(
      color: Colors.grey.shade900,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.terminal, color: Colors.green.shade300, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Console Output',
                  style: TextStyle(
                    color: Colors.green.shade300,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SelectableText(
              _consoleOutput,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'monospace',
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _runAllTests() async {
    // Don't run if code is empty
    if (_codeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write your solution first!')),
      );
      return;
    }

    setState(() {
      _isExecuting = true;
      _testResults = [];
      _consoleOutput = '';
    });

    final results = await DSAExecutionService.executeCode(
      _codeController.text,
      widget.testCases,
    );

    setState(() {
      _testResults = results.cast<ExecutionResult>();
      _isExecuting = false;
      _consoleOutput = _generateConsoleOutput(results.cast<ExecutionResult>());
    });
  }

  void _resetCode() {
    setState(() {
      _codeController.clear();
      _testResults = [];
      _consoleOutput = '';
      _hasUsedHint = false;
      _hasViewedFullCode = false;
      _hasSolved = false;
      _earnedScore = 0;
      _isShowingHint = false;
      _isShowingFullCode = false;
      widget.onScoreUpdate?.call(0);
    });
  }

  void _showHint() {
    setState(() {
      _isShowingHint = true;
      _isShowingFullCode = false;
    });
  }

  void _showFullCode() {
    setState(() {
      _isShowingFullCode = true;
      _isShowingHint = false;
    });
  }

  String _generateConsoleOutput(List<ExecutionResult> results) {
    final buffer = StringBuffer();
    buffer.writeln('=== Test Execution Summary ===');
    buffer.writeln('Total Tests: ${results.length}');
    buffer.writeln('Passed: ${results.where((r) => r.passed).length}');
    buffer.writeln('Failed: ${results.where((r) => !r.passed).length}');
    buffer.writeln('\n=== Details ===');

    for (int i = 0; i < results.length; i++) {
      final result = results[i];
      buffer.writeln('\nTest ${i + 1}: ${result.passed ? "✓ PASSED" : "✗ FAILED"}');
      if (!result.passed) {
        buffer.writeln('  Expected: ${result.expected}');
        buffer.writeln('  Got: ${result.output}');
        if (result.error.isNotEmpty) {
          buffer.writeln('  Error: ${result.error}');
        }
      }
    }

    return buffer.toString();
  }

  Widget _getDifficultyIcon(int difficulty) {
    if (difficulty == 1) {
      return const Icon(Icons.sentiment_satisfied, size: 16, color: Colors.green);
    } else if (difficulty == 2) {
      return const Icon(Icons.sentiment_neutral, size: 16, color: Colors.orange);
    } else {
      return const Icon(Icons.sentiment_very_dissatisfied, size: 16, color: Colors.red);
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }
}