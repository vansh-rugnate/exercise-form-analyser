import '../entities/rep_phase.dart';

class ExerciseState {
  final RepPhase currentPhase;
  final int repCount;

  const ExerciseState({
    required this.currentPhase,
    required this.repCount,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExerciseState &&
          runtimeType == other.runtimeType &&
          currentPhase == other.currentPhase &&
          repCount == other.repCount;

  @override
  int get hashCode => currentPhase.hashCode ^ repCount.hashCode;
}

abstract class ExerciseStrategy {
  String get name;
  
  /// Processes a new joint angle measurement and returns the updated state.
  ExerciseState processAngle(double angle);
  
  /// Resets repetition counts and resets to initial state.
  void reset();
}