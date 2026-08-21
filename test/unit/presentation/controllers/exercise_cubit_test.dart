import 'package:flutter_test/flutter_test.dart';
import 'package:exercise_form_analyser/domain/entities/pose_landmark_entity.dart';
import 'package:exercise_form_analyser/domain/strategies/bicep_curl_strategy.dart';
import 'package:exercise_form_analyser/presentation/controllers/exercise_cubit.dart';
import 'package:exercise_form_analyser/presentation/controllers/exercise_state.dart';

void main() {
  late ExerciseCubit cubit;
  late BicepCurlStrategy strategy;

  setUp(() {
    cubit = ExerciseCubit();
    strategy = BicepCurlStrategy();
  });

  tearDown(() {
    cubit.close();
  });

  test('initial status is ExerciseStatus.initial', () {
    expect(cubit.state.status, ExerciseStatus.initial);
  });

  test('processFrame updates state to tracking with computed values', () {
    final landmarks = [
      const PoseLandmarkEntity(
        type: PoseLandmarkType.leftShoulder,
        x: 0,
        y: 1,
        z: 0,
        likelihood: 0.9,
      ),
      const PoseLandmarkEntity(
        type: PoseLandmarkType.leftElbow,
        x: 0,
        y: 0,
        z: 0,
        likelihood: 0.9,
      ),
      const PoseLandmarkEntity(
        type: PoseLandmarkType.leftWrist,
        x: 1,
        y: 0,
        z: 0,
        likelihood: 0.9,
      ),
    ];

    cubit.processFrame(landmarks: landmarks, strategy: strategy);

    expect(cubit.state.status, ExerciseStatus.tracking);
    expect(cubit.state.currentAngle, closeTo(90.0, 0.1));
  });
}
