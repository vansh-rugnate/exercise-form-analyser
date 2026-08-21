import '../entities/form_feedback.dart';
import '../entities/rep_phase.dart';

abstract class FormRule {
  /// Evaluates current angle and spatial position data against posture constraints.
  FormFeedback evaluate({
    required double elbowAngle,
    required RepPhase currentPhase,
    double?
    elbowDriftDistance, // X/Z displacement of elbow relative to shoulder
  });
}
