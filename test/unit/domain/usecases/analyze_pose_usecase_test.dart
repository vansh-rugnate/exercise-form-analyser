import 'package:flutter_test/flutter_test.dart';
import 'package:exercise_form_analyser/domain/entities/pose_landmark_entity.dart';
import 'package:exercise_form_analyser/domain/strategies/bicep_curl_strategy.dart';
import 'package:exercise_form_analyser/domain/usecases/analyze_pose_usecase.dart';

void main() {
  late AnalyzePoseUseCase useCase;
  late BicepCurlStrategy strategy;

  setUp(() {
    useCase = AnalyzePoseUseCase();
    strategy = BicepCurlStrategy();
  });

  test(
    'should return ProcessPoseResult with calculated elbow angle and state',
    () {
      // 90-degree arm setup: Shoulder (0,1,0), Elbow (0,0,0), Wrist (1,0,0)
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

      final result = useCase.execute(landmarks: landmarks, strategy: strategy);

      expect(result, isNotNull);
      expect(result!.elbowAngle, closeTo(90.0, 0.1));
    },
  );

  test('should return null when required landmarks are missing', () {
    final incompleteLandmarks = [
      const PoseLandmarkEntity(
        type: PoseLandmarkType.leftShoulder,
        x: 0,
        y: 1,
        z: 0,
        likelihood: 0.9,
      ),
    ];

    final result = useCase.execute(
      landmarks: incompleteLandmarks,
      strategy: strategy,
    );

    expect(result, isNull);
  });
}
