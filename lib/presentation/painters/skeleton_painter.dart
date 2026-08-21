import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart'
    as mlkit;

import '../../domain/entities/pose_landmark_entity.dart';

class SkeletonPainter extends CustomPainter {
  final List<PoseLandmarkEntity> landmarks;
  final Size absoluteImageSize;
  final mlkit.InputImageRotation rotation;

  SkeletonPainter({
    required this.landmarks,
    required this.absoluteImageSize,
    this.rotation = mlkit.InputImageRotation.rotation0deg,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double scaleX = size.width / absoluteImageSize.width;
    final double scaleY = size.height / absoluteImageSize.height;

    final paintJoint = Paint()
      ..color = Colors.redAccent
      ..strokeWidth = 8.0
      ..style = PaintingStyle.fill;

    final paintBone = Paint()
      ..color = Colors.greenAccent
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke;

    final Map<PoseLandmarkType, Offset> points = {};

    for (final landmark in landmarks) {
      final offset = Offset(landmark.x * scaleX, landmark.y * scaleY);
      points[landmark.type] = offset;
      canvas.drawCircle(offset, 4.0, paintJoint);
    }

    void drawBone(PoseLandmarkType start, PoseLandmarkType end) {
      if (points.containsKey(start) && points.containsKey(end)) {
        canvas.drawLine(points[start]!, points[end]!, paintBone);
      }
    }

    // Connect Left Arm
    drawBone(PoseLandmarkType.leftShoulder, PoseLandmarkType.leftElbow);
    drawBone(PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist);
  }

  @override
  bool shouldRepaint(covariant SkeletonPainter oldDelegate) {
    return oldDelegate.landmarks != landmarks;
  }
}
