import 'package:camera/camera.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart'
    as mlkit;

import '../entities/pose_landmark_entity.dart';

abstract class PoseRepository {
  Future<List<PoseLandmarkEntity>> getLandmarksFromImage(
    CameraImage image,
    mlkit.InputImageRotation rotation,
  );
}
