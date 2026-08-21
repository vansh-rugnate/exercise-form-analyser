import 'package:equatable/equatable.dart';

enum ExerciseStatus { initial, tracking, paused, error }

class ExerciseUiState extends Equatable {
  final ExerciseStatus status;
  final int repCount;
  final String currentPhase;
  final double currentAngle;
  final String? formFeedback;

  const ExerciseUiState({
    this.status = ExerciseStatus.initial,
    this.repCount = 0,
    this.currentPhase = 'resting',
    this.currentAngle = 0.0,
    this.formFeedback,
  });

  ExerciseUiState copyWith({
    ExerciseStatus? status,
    int? repCount,
    String? currentPhase,
    double? currentAngle,
    String? formFeedback,
  }) {
    return ExerciseUiState(
      status: status ?? this.status,
      repCount: repCount ?? this.repCount,
      currentPhase: currentPhase ?? this.currentPhase,
      currentAngle: currentAngle ?? this.currentAngle,
      formFeedback: formFeedback,
    );
  }

  @override
  List<Object?> get props => [
    status,
    repCount,
    currentPhase,
    currentAngle,
    formFeedback,
  ];
}
