import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart'
    as mlkit;

import 'package:exercise_form_analyser/domain/entities/pose_landmark_entity.dart';

abstract class PoseDetectorDatasource {
  Future<List<PoseLandmarkEntity>> processImage(
    CameraImage image,
    mlkit.InputImageRotation rotation,
  );
  Future<void> dispose();
}

class PoseDetectorDatasourceImpl implements PoseDetectorDatasource {
  final mlkit.PoseDetector _poseDetector;

  PoseDetectorDatasourceImpl({mlkit.PoseDetector? poseDetector})
    : _poseDetector =
          poseDetector ??
          mlkit.PoseDetector(
            options: mlkit.PoseDetectorOptions(
              mode: mlkit.PoseDetectionMode.stream,
              model: mlkit.PoseDetectionModel.base,
            ),
          );

  @override
  Future<List<PoseLandmarkEntity>> processImage(
    CameraImage image,
    mlkit.InputImageRotation rotation,
  ) async {
    final WriteBuffer allBytes = WriteBuffer();
    for (final Plane plane in image.planes) {
      allBytes.putUint8List(plane.bytes);
    }
    final bytes = allBytes.done().buffer.asUint8List();

    final inputImage = mlkit.InputImage.fromBytes(
      bytes: bytes,
      metadata: mlkit.InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation,
        format: mlkit.InputImageFormat.bgra8888,
        bytesPerRow: image.planes[0].bytesPerRow,
      ),
    );

    final poses = await _poseDetector.processImage(inputImage);
    if (poses.isEmpty) return [];

    final pose = poses.first;
    final List<PoseLandmarkEntity> landmarks = [];

    pose.landmarks.forEach((type, landmark) {
      final mappedType = _mapLandmarkType(type);
      if (mappedType != null && landmark.likelihood >= 0.7) {
        landmarks.add(
          PoseLandmarkEntity(
            type: mappedType,
            x: landmark.x,
            y: landmark.y,
            z: landmark.z,
            likelihood: landmark.likelihood,
          ),
        );
      }
    });

    return landmarks;
  }

  PoseLandmarkType? _mapLandmarkType(mlkit.PoseLandmarkType type) {
    switch (type) {
      case mlkit.PoseLandmarkType.leftShoulder:
        return PoseLandmarkType.leftShoulder;
      case mlkit.PoseLandmarkType.rightShoulder:
        return PoseLandmarkType.rightShoulder;
      case mlkit.PoseLandmarkType.leftElbow:
        return PoseLandmarkType.leftElbow;
      case mlkit.PoseLandmarkType.rightElbow:
        return PoseLandmarkType.rightElbow;
      case mlkit.PoseLandmarkType.leftWrist:
        return PoseLandmarkType.leftWrist;
      case mlkit.PoseLandmarkType.rightWrist:
        return PoseLandmarkType.rightWrist;
      case mlkit.PoseLandmarkType.leftHip:
        return PoseLandmarkType.leftHip;
      case mlkit.PoseLandmarkType.rightHip:
        return PoseLandmarkType.rightHip;
      case mlkit.PoseLandmarkType.leftKnee:
        return PoseLandmarkType.leftKnee;
      case mlkit.PoseLandmarkType.rightKnee:
        return PoseLandmarkType.rightKnee;
      case mlkit.PoseLandmarkType.leftAnkle:
        return PoseLandmarkType.leftAnkle;
      case mlkit.PoseLandmarkType.rightAnkle:
        return PoseLandmarkType.rightAnkle;
      default:
        return null;
    }
  }

  @override
  Future<void> dispose() async {
    await _poseDetector.close();
  }
}
