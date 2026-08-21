import 'package:camera/camera.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart'
    as mlkit;

import '../../domain/entities/pose_landmark_entity.dart';
import '../../domain/repositories/pose_repository.dart';
import '../datasources/pose_detector_datasource.dart';

class PoseRepositoryImpl implements PoseRepository {
  final PoseDetectorDatasource datasource;

  PoseRepositoryImpl({required this.datasource});

  @override
  Future<List<PoseLandmarkEntity>> getLandmarksFromImage(
    CameraImage image,
    mlkit.InputImageRotation rotation,
  ) {
    return datasource.processImage(image, rotation);
  }
}
