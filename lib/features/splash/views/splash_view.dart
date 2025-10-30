import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_gradients.dart';
import '../../../widgets/app_error.dart';
import '../../../widgets/app_loader.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.splash,
        ),
        child: SafeArea(
          child: Center(
            child: Obx(() {
              switch (controller.status.value) {
                case LoadStatus.loading:
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(AppImages.logo, height: 64, color: AppColors.white),
                      const SizedBox(height: 24),
                      const AppLoader(color: AppColors.white),
                    ],
                  );
                case LoadStatus.error:
                  return AppError(message: controller.errorMessage.value, onRetry: controller.retry);
                case LoadStatus.done:
                  return const SizedBox.shrink();
              }
            }),
          ),
        ),
      ),
    );
  }
}
