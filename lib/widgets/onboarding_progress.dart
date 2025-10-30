import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class OnboardingProgress extends StatelessWidget {
  final int count;
  final int index;
  const OnboardingProgress({super.key, required this.count, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: 44,
          height: 6,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.primary.withOpacity(0.3),
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}
