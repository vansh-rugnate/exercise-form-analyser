import 'dart:math' as math;

import 'package:vector_math/vector_math_64.dart';

class AngleCalculator {
  /// Calculates the 3D joint angle in degrees given three landmark points:
  /// [a] (e.g., Shoulder), [b] (e.g., Elbow/Vertex), and [c] (e.g., Wrist).
  static double calculate3DAngle(Vector3 a, Vector3 b, Vector3 c) {
    // Define vectors BA = A - B and BC = C - B
    final ba = a - b;
    final bc = c - b;

    // Compute magnitudes
    final baLength = ba.length;
    final bcLength = bc.length;

    // Guard against division by zero
    if (baLength == 0 || bcLength == 0) {
      return 0.0;
    }

    // Dot product: BA . BC
    final dotProduct = ba.dot(bc);

    // Cosine theta clamp to handle floating-point rounding errors [-1.0, 1.0]
    final cosTheta = (dotProduct / (baLength * bcLength)).clamp(-1.0, 1.0);

    // Angle in radians converted to degrees: acos(cosTheta) * (180 / pi)
    final angleInRadians = math.acos(cosTheta);
    return angleInRadians * (180.0 / math.pi);
  }
}
