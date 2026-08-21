enum PoseLandmarkType {
  leftShoulder,
  rightShoulder,
  leftElbow,
  rightElbow,
  leftWrist,
  rightWrist,
  leftHip,
  rightHip,
  leftKnee,
  rightKnee,
  leftAnkle,
  rightAnkle,
}

class PoseLandmarkEntity {
  final PoseLandmarkType type;
  final double x;
  final double y;
  final double z;
  final double likelihood;

  const PoseLandmarkEntity({
    required this.type,
    required this.x,
    required this.y,
    required this.z,
    required this.likelihood,
  });

  bool get isValid => likelihood >= 0.7;
}
