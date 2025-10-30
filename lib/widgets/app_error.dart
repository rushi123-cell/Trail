import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'app_button.dart';

class AppError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const AppError({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.white, fontSize: 16),
        ),
        const SizedBox(height: 12),
        AppButton(label: 'Retry', onPressed: onRetry),
      ],
    );
  }
}
