import '../entities/form_feedback.dart';
import '../entities/rep_phase.dart';
import 'form_rule.dart';

/// Detects if the arm failed to extend sufficiently (> 160°) during resting/eccentric phases.
class IncompleteExtensionRule implements FormRule {
  final double minExtensionThreshold;

  const IncompleteExtensionRule({this.minExtensionThreshold = 160.0});

  @override
  FormFeedback evaluate({
    required double elbowAngle,
    required RepPhase currentPhase,
    double? elbowDriftDistance,
  }) {
    if (currentPhase == RepPhase.resting &&
        elbowAngle < minExtensionThreshold) {
      return const FormFeedback(
        errorType: FormErrorType.incompleteExtension,
        message: 'Fully extend your arm at the bottom',
      );
    }
    return FormFeedback.none;
  }
}

/// Detects if peak contraction failed to reach deep flexion (< 45°).
class IncompleteFlexionRule implements FormRule {
  final double maxFlexionThreshold;

  const IncompleteFlexionRule({this.maxFlexionThreshold = 45.0});

  @override
  FormFeedback evaluate({
    required double elbowAngle,
    required RepPhase currentPhase,
    double? elbowDriftDistance,
  }) {
    if (currentPhase == RepPhase.concentric &&
        elbowAngle > maxFlexionThreshold) {
      // Checked dynamically or upon transition state
      return const FormFeedback(
        errorType: FormErrorType.incompleteFlexion,
        message: 'Squeeze fully at the top of the curl',
      );
    }
    return FormFeedback.none;
  }
}

/// Detects forward/lateral movement of the elbow relative to torso position.
class ElbowDriftRule implements FormRule {
  final double maxAllowedDrift;

  const ElbowDriftRule({
    this.maxAllowedDrift = 0.15,
  }); // Metric spatial offset threshold

  @override
  FormFeedback evaluate({
    required double elbowAngle,
    required RepPhase currentPhase,
    double? elbowDriftDistance,
  }) {
    if (elbowDriftDistance != null && elbowDriftDistance > maxAllowedDrift) {
      return const FormFeedback(
        errorType: FormErrorType.elbowDrift,
        message: 'Keep your elbows pinned to your side',
      );
    }
    return FormFeedback.none;
  }
}
