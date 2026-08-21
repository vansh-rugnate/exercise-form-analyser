import 'package:flutter_test/flutter_test.dart';
import 'package:exercise_form_analyser/domain/entities/rep_phase.dart';
import 'package:exercise_form_analyser/domain/strategies/bicep_curl_strategy.dart';

void main() {
  group('BicepCurlStrategy - Phase Transitions & Rep Counter', () {
    late BicepCurlStrategy strategy;

    setUp(() {
      strategy = BicepCurlStrategy();
    });

    test('Initial state should be Resting with 0 reps', () {
      expect(strategy.currentState.currentPhase, RepPhase.resting);
      expect(strategy.currentState.repCount, 0);
    });

    group('Concentric Transition (160° Threshold)', () {
      test('Stays in Resting above 160°', () {
        strategy.processAngle(170.0);
        final state = strategy.processAngle(160.1);

        expect(state.currentPhase, RepPhase.resting);
      });

      test(
        'Transitions from Resting to Concentric on or below 160° boundary',
        () {
          strategy.processAngle(170.0);
          final stateOnBoundary = strategy.processAngle(160.0);

          expect(stateOnBoundary.currentPhase, RepPhase.concentric);

          strategy = BicepCurlStrategy(); // Reset strategy state
          strategy.processAngle(170.0);
          final stateBelowBoundary = strategy.processAngle(159.9);

          expect(stateBelowBoundary.currentPhase, RepPhase.concentric);
        },
      );
    });

    group('Peak Transition (45° Threshold)', () {
      test('Stays in Concentric above 45°', () {
        strategy.processAngle(170.0); // Resting
        strategy.processAngle(100.0); // Concentric
        final state = strategy.processAngle(45.1);

        expect(state.currentPhase, RepPhase.concentric);
      });

      test('Transitions from Concentric to Peak on or below 45° boundary', () {
        strategy.processAngle(170.0);
        strategy.processAngle(100.0);
        final stateOnBoundary = strategy.processAngle(45.0);

        expect(stateOnBoundary.currentPhase, RepPhase.peak);

        strategy = BicepCurlStrategy();
        strategy.processAngle(170.0);
        strategy.processAngle(100.0);
        final stateBelowBoundary = strategy.processAngle(44.9);

        expect(stateBelowBoundary.currentPhase, RepPhase.peak);
      });
    });

    group('Eccentric Transition (45° Upper Threshold)', () {
      test('Stays in Peak on or below 45°', () {
        strategy.processAngle(170.0);
        strategy.processAngle(100.0);
        strategy.processAngle(40.0); // Peak
        final state = strategy.processAngle(45.0);

        expect(state.currentPhase, RepPhase.peak);
      });

      test('Transitions from Peak to Eccentric strictly above 45°', () {
        strategy.processAngle(170.0);
        strategy.processAngle(100.0);
        strategy.processAngle(40.0); // Peak
        final state = strategy.processAngle(45.1);

        expect(state.currentPhase, RepPhase.eccentric);
      });
    });

    group('Full Cycle and Edge Cases', () {
      test('Completes a full rep cycle on boundary values and increments rep counter', () {
        strategy.processAngle(160.0); // Concentric trigger
        strategy.processAngle(100.0); // Mid-way flex
        strategy.processAngle(45.0); // Peak trigger
        strategy.processAngle(45.1); // Eccentric trigger
        final finalState = strategy.processAngle(
          160.0,
        ); // Return to resting trigger

        expect(finalState.currentPhase, RepPhase.resting);
        expect(finalState.repCount, 1);
      });

      test(
        'Does not increment rep count if Peak phase threshold was not reached',
        () {
          strategy.processAngle(170.0); // Resting
          strategy.processAngle(100.0); // Concentric
          strategy.processAngle(
            45.1,
          ); // Lowest angle reached (missed peak by 0.1°)
          strategy.processAngle(100.0); // Lowering early
          final state = strategy.processAngle(160.0); // Return to resting

          expect(state.repCount, 0);
        },
      );
    });
  });
}
