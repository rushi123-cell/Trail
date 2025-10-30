import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trail_project/utils/app_images.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_gradients.dart';
import '../../../utils/app_strings.dart';
import '../../../widgets/onboarding_progress.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Container(
        child: SafeArea(
          child: Column(
            children: [
              // Top bar with back and brand
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Obx(() {
                      final canGoBack = controller.page.value > 0;
                      return GestureDetector(
                        onTap: canGoBack ? controller.back : null,
                        child: Opacity(
                          opacity: 1,
                          child: Row(
                            children: [
                               Image.asset(AppImages.back, width: 24, height: 24),
                            ],
                          ),
                        ),
                      );
                    }),
                    const Spacer(),
                    const Text(
                      AppStrings.brand,
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 28),
                  ],
                ),
              ),
              // Illustration area
              Expanded(
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: controller.pageController,
                      onPageChanged: controller.onPageChanged,
                      itemCount: controller.items.length,
                      physics: const ClampingScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = controller.items[index];
                        return Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: EdgeInsets.only(top: media.size.height * 0.06),
                            child: Image.asset(
                              item.image,
                              width: media.size.width,
                              fit: BoxFit.contain,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // Content area
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Obx(() {
                  final idx = controller.page.value;
                  final item = controller.items[idx];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Title with highlighted word
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: item.titlePrefix,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: item.titleHighlight,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            TextSpan(
                              text: item.titleSuffix,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Options with bullets
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _bulletOption(label: item.optionLeft, active: true),
                          const SizedBox(width: 28),
                          _bulletOption(label: item.optionRight, active: false),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Slider indicator
                      OnboardingProgress(count: controller.items.length, index: idx),
                      const SizedBox(height: 16),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
      // Tap anywhere right side to go next (optional UX)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: controller.next,
          child: const SizedBox(width: 160, height: 1),
        ),
      ),
    );
  }

  Widget _bulletOption({required String label, required bool active}) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.textSecondary.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: active ? AppColors.primary : AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
