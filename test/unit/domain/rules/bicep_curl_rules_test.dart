import 'package:flutter_test/flutter_test.dart';
import 'package:exercise_form_analyser/domain/entities/form_feedback.dart';
import 'package:exercise_form_analyser/domain/entities/rep_phase.dart';
import 'package:exercise_form_analyser/domain/rules/bicep_curl_rules.dart';

void main() {
  group('Bicep Curl Posture Rules Unit Tests', () {
    late IncompleteExtensionRule extensionRule;
    late IncompleteFlexionRule flexionRule;
    late ElbowDriftRule driftRule;

    setUp(() {
      extensionRule = const IncompleteExtensionRule();
      flexionRule = const IncompleteFlexionRule();
      driftRule = const ElbowDriftRule();
    });

    test('IncompleteExtensionRule triggers warning when resting elbow angle is < 160°', () {
      final feedback = extensionRule.evaluate(
        elbowAngle: 140.0,
        currentPhase: RepPhase.resting,
      );

      expect(feedback.errorType, FormErrorType.incompleteExtension);
      expect(feedback.message, 'Fully extend your arm at the bottom');
    });

    test('IncompleteFlexionRule flags error during high concentric angle', () {
      final feedback = flexionRule.evaluate(
        elbowAngle: 65.0,
        currentPhase: RepPhase.concentric,
      );

      expect(feedback.errorType, FormErrorType.incompleteFlexion);
    });

    test(
      'ElbowDriftRule flags warning when elbow displacement exceeds threshold',
      () {
        final feedback = driftRule.evaluate(
          elbowAngle: 90.0,
          currentPhase: RepPhase.concentric,
          elbowDriftDistance: 0.25, // Exceeds 0.15 max drift
        );

        expect(feedback.errorType, FormErrorType.elbowDrift);
        expect(feedback.message, 'Keep your elbows pinned to your side');
      },
    );

    test('All rules pass cleanly on perfect posture sequence', () {
      final feedback = driftRule.evaluate(
        elbowAngle: 90.0,
        currentPhase: RepPhase.concentric,
        elbowDriftDistance: 0.05,
      );

      expect(feedback.errorType, FormErrorType.none);
    });
  });
}
