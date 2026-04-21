// lib/data/models/execution_result.dart
import 'package:hive/hive.dart';
part 'execution_result.g.dart';

@HiveType(typeId: 9)
class ExecutionResult {
  @HiveField(0)
  final bool success;

  @HiveField(1)
  final String output;

  @HiveField(2)
  final String expected;

  @HiveField(3)
  final bool passed;

  @HiveField(4)
  final String error;

  @HiveField(5)
  final int executionTime;

  ExecutionResult({
    required this.success,
    required this.output,
    required this.expected,
    required this.passed,
    required this.error,
    required this.executionTime,
  });

  factory ExecutionResult.passed(String output, String expected, int time) {
    return ExecutionResult(
      success: true,
      output: output,
      expected: expected,
      passed: true,
      error: '',
      executionTime: time,
    );
  }

  factory ExecutionResult.failed(String output, String expected, String error) {
    return ExecutionResult(
      success: false,
      output: output,
      expected: expected,
      passed: false,
      error: error,
      executionTime: 0,
    );
  }

  @override
  String toString() {
    return 'ExecutionResult(passed: $passed, output: $output, expected: $expected)';
  }
}