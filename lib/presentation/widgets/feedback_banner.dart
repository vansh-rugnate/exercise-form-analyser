import 'package:flutter/material.dart';

class FeedbackBanner extends StatelessWidget {
  final String? feedback;
  final String phase;

  const FeedbackBanner({super.key, this.feedback, required this.phase});

  @override
  Widget build(BuildContext context) {
    final bool hasError = feedback != null && feedback != 'Good Form';
    final Color backgroundColor = hasError
        ? Colors.red.withValues(alpha: 0.85)
        : Colors.green.withValues(alpha: 0.85);

    return Positioned(
      top: 50,
      left: 20,
      right:
          70, // Increased right offset to avoid overlapping the 'X' back button
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Phase: $phase',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              feedback ?? 'Good Form',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
