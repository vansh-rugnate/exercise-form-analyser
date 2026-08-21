import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart';
import 'package:exercise_form_analyser/core/math/angle_calculator.dart';

void main() {
  group('AngleCalculator - 3D Vector Math', () {
    test('Calculates perpendicular 3D vectors as 90 degrees', () {
      final shoulder = Vector3(0, 1, 0);
      final elbow = Vector3(0, 0, 0);
      final wrist = Vector3(1, 0, 0);

      final angle = AngleCalculator.calculate3DAngle(shoulder, elbow, wrist);

      expect(angle, closeTo(90.0, 0.01));
    });

    test('Calculates fully extended 180 degree angle', () {
      final shoulder = Vector3(0, 1, 0);
      final elbow = Vector3(0, 0, 0);
      final wrist = Vector3(0, -1, 0);

      final angle = AngleCalculator.calculate3DAngle(shoulder, elbow, wrist);

      expect(angle, closeTo(180.0, 0.01));
    });

    test('Calculates acute 45 degree angle in 3D space', () {
      final shoulder = Vector3(0, 1, 0);
      final elbow = Vector3(0, 0, 0);
      final wrist = Vector3(1, 1, 0);

      final angle = AngleCalculator.calculate3DAngle(shoulder, elbow, wrist);

      expect(angle, closeTo(45.0, 0.01));
    });
  });
}
