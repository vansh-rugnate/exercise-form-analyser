import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'presentation/controllers/exercise_cubit.dart';
import 'presentation/screens/camera_view_screen.dart';

List<CameraDescription> _cameras = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    _cameras = await availableCameras();
  } catch (e) {
    debugPrint('Hardware camera error: $e');
  }
  runApp(const ExerciseFormAnalyserApp());
}

class ExerciseFormAnalyserApp extends StatelessWidget {
  const ExerciseFormAnalyserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExerciseCubit(),
      child: MaterialApp(
        title: 'Exercise Form Analyser',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        home: CameraViewScreen(cameras: _cameras),
      ),
    );
  }
}
