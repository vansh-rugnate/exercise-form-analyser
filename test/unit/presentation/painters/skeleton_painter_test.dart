import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:exercise_form_analyser/domain/entities/pose_landmark_entity.dart';
import 'package:exercise_form_analyser/presentation/painters/skeleton_painter.dart';

void main() {
  testWidgets('SkeletonPainter renders custom canvas correctly', (
    WidgetTester tester,
  ) async {
    final landmarks = [
      const PoseLandmarkEntity(
        type: PoseLandmarkType.leftShoulder,
        x: 100,
        y: 100,
        z: 0,
        likelihood: 0.9,
      ),
      const PoseLandmarkEntity(
        type: PoseLandmarkType.leftElbow,
        x: 100,
        y: 200,
        z: 0,
        likelihood: 0.9,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomPaint(
            size: const Size(400, 800),
            painter: SkeletonPainter(
              landmarks: landmarks,
              absoluteImageSize: const Size(400, 800),
            ),
          ),
        ),
      ),
    );

    expect(
      find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is SkeletonPainter,
      ),
      findsOneWidget,
    );
  });
}
