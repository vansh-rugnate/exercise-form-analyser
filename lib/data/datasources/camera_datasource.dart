import 'package:camera/camera.dart';

abstract class CameraDatasource {
  Future<void> initialiseCamera(CameraDescription cameraDescription);
  void startImageStream(Function(CameraImage image) onAvailable);
  Future<void> dispose();
  CameraController? get controller;
}

class CameraDatasourceImpl implements CameraDatasource {
  CameraController? _controller;

  @override
  CameraController? get controller => _controller;

  @override
  Future<void> initialiseCamera(CameraDescription cameraDescription) async {
    _controller = CameraController(
      cameraDescription,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup:
          ImageFormatGroup.bgra8888, // Optimal format for iOS ML Kit processing
    );

    await _controller!.initialize();
  }

  @override
  void startImageStream(Function(CameraImage image) onAvailable) {
    if (_controller == null || !_controller!.value.isInitialized) {
      throw Exception(
        'Camera must be initialised before starting image stream.',
      );
    }

    if (_controller!.value.isStreamingImages) return;

    _controller!.startImageStream(onAvailable);
  }

  @override
  Future<void> dispose() async {
    if (_controller != null) {
      await _controller!.stopImageStream();
      await _controller!.dispose();
      _controller = null;
    }
  }
}
