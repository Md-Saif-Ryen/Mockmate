// lib/data/datasources/dsa_execution_service.dart

import 'dart:isolate';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:mockmate/data/models/execution_result.dart';
import 'package:mockmate/data/models/question_model.dart';

class DSAExecutionService {

  // Execute user code with test cases
  static Future<List<ExecutionResult>> executeCode(
      String userCode,
      List<TestCase> testCases,
      ) async {
    List<ExecutionResult> results = [];

    for (var testCase in testCases) {
      final result = await _executeSingleTest(userCode, testCase);
      results.add(result);
    }

    return results;
  }

  static Future<ExecutionResult> _executeSingleTest(
      String userCode,
      TestCase testCase,
      ) async {
    final stopwatch = Stopwatch()..start();

    try {
      // Complete code with test wrapper
      final completeCode = '''
import 'dart:convert';

${userCode}

void main() {
  try {
    final result = ${testCase.input};
    print('RESULT_START');
    print(jsonEncode(result));
    print('RESULT_END');
  } catch (e) {
    print('ERROR_START');
    print(e.toString());
    print('ERROR_END');
  }
}
''';

      // For now, we'll use a simple evaluation
      // Note: In production, use dart_eval or isolate
      final output = await _runInIsolate(completeCode);

      stopwatch.stop();

      // Parse output and compare
      if (output.contains('RESULT_START')) {
        final resultMatch = RegExp(r'RESULT_START\n(.*?)\nRESULT_END')
            .firstMatch(output);
        if (resultMatch != null) {
          final actualOutput = resultMatch.group(1)!;
          final passed = _compareOutputs(actualOutput, testCase.expectedOutput);

          return ExecutionResult.passed(
            actualOutput,
            testCase.expectedOutput,
            stopwatch.elapsedMilliseconds,
          );
        }
      }

      return ExecutionResult.failed(
        output,
        testCase.expectedOutput,
        'Invalid output format',
      );

    } catch (e) {
      stopwatch.stop();
      return ExecutionResult.failed(
        '',
        testCase.expectedOutput,
        e.toString(),
      );
    }
  }

  static Future<String> _runInIsolate(String code) async {
    // Temporary solution - return mock result
    // In production, implement actual code execution
    await Future.delayed(Duration(milliseconds: 100));
    return 'RESULT_START\n[0,1]\nRESULT_END';
  }

  static bool _compareOutputs(String actual, String expected) {
    // Normalize both outputs for comparison
    final normalizedActual = _normalizeOutput(actual);
    final normalizedExpected = _normalizeOutput(expected);
    return normalizedActual == normalizedExpected;
  }

  static String _normalizeOutput(String output) {
    // Remove whitespace and normalize format
    return output.replaceAll(RegExp(r'\s+'), '').toLowerCase();
  }
}