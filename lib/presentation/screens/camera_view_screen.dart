import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart'
    as mlkit;

import '../../domain/entities/pose_landmark_entity.dart';
import '../../domain/strategies/bicep_curl_strategy.dart';
import '../controllers/exercise_cubit.dart';
import '../controllers/exercise_state.dart';
import '../painters/skeleton_painter.dart';
import '../widgets/feedback_banner.dart';

class CameraViewScreen extends StatefulWidget {
  final List<CameraDescription> cameras;

  const CameraViewScreen({super.key, required this.cameras});

  @override
  State<CameraViewScreen> createState() => _CameraViewScreenState();
}

class _CameraViewScreenState extends State<CameraViewScreen> {
  CameraController? _cameraController;
  late final mlkit.PoseDetector _poseDetector;
  final BicepCurlStrategy _strategy = BicepCurlStrategy();
  bool _isProcessing = false;
  List<PoseLandmarkEntity> _currentLandmarks = [];

  @override
  void initState() {
    super.initState();
    _poseDetector = mlkit.PoseDetector(
      options: mlkit.PoseDetectorOptions(mode: mlkit.PoseDetectionMode.stream),
    );
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    if (widget.cameras.isEmpty) return;

    final selectedCamera = widget.cameras.firstWhere(
      (cam) => cam.lensDirection == CameraLensDirection.front,
      orElse: () => widget.cameras.first,
    );

    _cameraController = CameraController(
      selectedCamera,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.bgra8888,
    );

    await _cameraController?.initialize();
    if (!mounted) return;

    unawaited(_cameraController?.startImageStream(_processCameraImage));
    setState(() {});
  }

  Future<void> _processCameraImage(CameraImage image) async {
    if (_isProcessing) return;
    _isProcessing = true;

    try {
      final camera = widget.cameras.first;
      final imageRotation =
          mlkit.InputImageRotationValue.fromRawValue(
            camera.sensorOrientation,
          ) ??
          mlkit.InputImageRotation.rotation0deg;
      final inputImageFormat =
          mlkit.InputImageFormatValue.fromRawValue(image.format.raw) ??
          mlkit.InputImageFormat.nv21;

      final inputImageData = mlkit.InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: imageRotation,
        format: inputImageFormat,
        bytesPerRow: image.planes[0].bytesPerRow,
      );

      final inputImage = mlkit.InputImage.fromBytes(
        bytes: image.planes[0].bytes,
        metadata: inputImageData,
      );

      final poses = await _poseDetector.processImage(inputImage);

      if (poses.isNotEmpty && mounted) {
        final landmarks = poses.first.landmarks.values.map((lm) {
          return PoseLandmarkEntity(
            type: _mapMlKitTypeToDomain(lm.type),
            x: lm.x,
            y: lm.y,
            z: lm.z,
            likelihood: lm.likelihood,
          );
        }).toList();

        setState(() {
          _currentLandmarks = landmarks;
        });

        context.read<ExerciseCubit>().processFrame(
          landmarks: landmarks,
          strategy: _strategy,
        );
      }
    } catch (e) {
      debugPrint('Error processing frame: $e');
    } finally {
      _isProcessing = false;
    }
  }

  PoseLandmarkType _mapMlKitTypeToDomain(mlkit.PoseLandmarkType type) {
    switch (type) {
      case mlkit.PoseLandmarkType.leftShoulder:
        return PoseLandmarkType.leftShoulder;
      case mlkit.PoseLandmarkType.leftElbow:
        return PoseLandmarkType.leftElbow;
      case mlkit.PoseLandmarkType.leftWrist:
        return PoseLandmarkType.leftWrist;
      default:
        return PoseLandmarkType.leftShoulder;
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _poseDetector.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final imageSize = Size(
      _cameraController!.value.previewSize!.height,
      _cameraController!.value.previewSize!.width,
    );

    return Scaffold(
      body: BlocBuilder<ExerciseCubit, ExerciseUiState>(
        builder: (context, state) {
          return Stack(
            fit: StackFit.expand,
            children: [
              CameraPreview(_cameraController!),
              CustomPaint(
                painter: SkeletonPainter(
                  landmarks: _currentLandmarks,
                  absoluteImageSize: imageSize,
                ),
              ),
              FeedbackBanner(
                phase: state.currentPhase,
                feedback: state.formFeedback,
              ),
              Positioned(
                top: 50,
                right: 20,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 40,
                left: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  color: Colors.black87,
                  child: Text(
                    'Reps: ${state.repCount}  |  Angle: ${state.currentAngle.toStringAsFixed(1)}°',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
