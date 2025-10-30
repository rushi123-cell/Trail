import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  static const splash = LinearGradient(
    colors: [
      Color(0xFFFFA000),
      AppColors.primary,
      AppColors.secondary,
    ],
    stops: [0.0, 0.35, 1.0],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
