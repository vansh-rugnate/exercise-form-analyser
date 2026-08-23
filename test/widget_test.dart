import 'package:flutter_test/flutter_test.dart';
import 'package:exercise_form_analyser/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ExerciseFormAnalyserApp());
  });
}
