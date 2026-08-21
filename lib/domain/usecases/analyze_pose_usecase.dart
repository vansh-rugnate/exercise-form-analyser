import 'package:collection/collection.dart';
import 'package:vector_math/vector_math_64.dart';
import '../../core/math/angle_calculator.dart';
import '../entities/pose_landmark_entity.dart';
import '../strategies/exercise_strategy.dart';

class ProcessPoseResult {
  final double elbowAngle;
  final ExerciseState state;

  ProcessPoseResult({
    required this.elbowAngle,
    required this.state,
  });
}

class AnalyzePoseUseCase {
  ProcessPoseResult? execute({
    required List<PoseLandmarkEntity> landmarks,
    required ExerciseStrategy strategy,
  }) {
    final shoulder = _getVector(landmarks, PoseLandmarkType.leftShoulder);
    final elbow = _getVector(landmarks, PoseLandmarkType.leftElbow);
    final wrist = _getVector(landmarks, PoseLandmarkType.leftWrist);

    if (shoulder == null || elbow == null || wrist == null) {
      return null;
    }

    final elbowAngle = AngleCalculator.calculate3DAngle(
      shoulder,
      elbow,
      wrist,
    );

    final updatedState = strategy.processAngle(elbowAngle);

    return ProcessPoseResult(
      elbowAngle: elbowAngle,
      state: updatedState,
    );
  }

  Vector3? _getVector(
    List<PoseLandmarkEntity> landmarks,
    PoseLandmarkType type,
  ) {
    final landmark = landmarks.firstWhereOrNull((l) => l.type == type);
    if (landmark == null) return null;
    return Vector3(landmark.x, landmark.y, landmark.z);
  }
}