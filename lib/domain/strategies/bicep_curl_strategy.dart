import '../entities/rep_phase.dart';
import 'exercise_strategy.dart';

class BicepCurlStrategy implements ExerciseStrategy {
  @override
  String get name => 'Bicep Curl';

  RepPhase _currentPhase = RepPhase.resting;
  int _repCount = 0;
  bool _reachedPeak = false;

  ExerciseState get currentState => ExerciseState(
        currentPhase: _currentPhase,
        repCount: _repCount,
      );

  @override
  ExerciseState processAngle(double angle) {
    switch (_currentPhase) {
      case RepPhase.resting:
        if (angle <= 160.0) {
          _currentPhase = RepPhase.concentric;
        }
        break;

      case RepPhase.concentric:
        if (angle <= 45.0) {
          _currentPhase = RepPhase.peak;
          _reachedPeak = true;
        } else if (angle > 160.0) {
          _currentPhase = RepPhase.resting;
        }
        break;

      case RepPhase.peak:
        if (angle > 45.0) {
          _currentPhase = RepPhase.eccentric;
        }
        break;

      case RepPhase.eccentric:
        if (angle >= 160.0) {
          _currentPhase = RepPhase.resting;
          if (_reachedPeak) {
            _repCount++;
            _reachedPeak = false; // Reset flag for next rep
          }
        } else if (angle <= 45.0) {
          _currentPhase = RepPhase.peak;
        }
        break;
    }

    return currentState;
  }

  @override
  void reset() {
    _currentPhase = RepPhase.resting;
    _repCount = 0;
    _reachedPeak = false;
  }
}