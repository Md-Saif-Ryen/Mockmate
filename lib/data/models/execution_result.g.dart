// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'execution_result.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ExecutionResultAdapter extends TypeAdapter<ExecutionResult> {
  @override
  final int typeId = 9;

  @override
  ExecutionResult read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ExecutionResult(
      success: fields[0] as bool,
      output: fields[1] as String,
      expected: fields[2] as String,
      passed: fields[3] as bool,
      error: fields[4] as String,
      executionTime: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, ExecutionResult obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.success)
      ..writeByte(1)
      ..write(obj.output)
      ..writeByte(2)
      ..write(obj.expected)
      ..writeByte(3)
      ..write(obj.passed)
      ..writeByte(4)
      ..write(obj.error)
      ..writeByte(5)
      ..write(obj.executionTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExecutionResultAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
