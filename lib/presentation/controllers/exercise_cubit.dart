import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pose_landmark_entity.dart';
import '../../domain/strategies/exercise_strategy.dart';
import '../../domain/usecases/analyze_pose_usecase.dart';
import 'exercise_state.dart';

class ExerciseCubit extends Cubit<ExerciseUiState> {
  final AnalyzePoseUseCase _analyzePoseUseCase;

  ExerciseCubit({AnalyzePoseUseCase? analyzePoseUseCase})
    : _analyzePoseUseCase = analyzePoseUseCase ?? AnalyzePoseUseCase(),
      super(const ExerciseUiState());

  void processFrame({
    required List<PoseLandmarkEntity> landmarks,
    required ExerciseStrategy strategy,
  }) {
    final result = _analyzePoseUseCase.execute(
      landmarks: landmarks,
      strategy: strategy,
    );

    if (result == null) return;

    emit(
      state.copyWith(
        status: ExerciseStatus.tracking,
        repCount: result.state.repCount,
        currentAngle: result.elbowAngle,
        currentPhase: result.state.currentPhase.name,
      ),
    );
  }

  void reset() {
    emit(const ExerciseUiState());
  }
}
