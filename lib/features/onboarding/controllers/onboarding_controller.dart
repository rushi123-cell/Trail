import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_strings.dart';
import '../../../routes/app_routes.dart';

class OnboardingItem {
  final String image;
  final String titlePrefix;
  final String titleHighlight;
  final String titleSuffix;
  final String subtitle;
  final String optionLeft;
  final String optionRight;

  OnboardingItem({
    required this.image,
    required this.titlePrefix,
    required this.titleHighlight,
    required this.titleSuffix,
    required this.subtitle,
    required this.optionLeft,
    required this.optionRight,
  });
}

class OnboardingController extends GetxController {
  final page = 0.obs;
  late final PageController pageController;
  bool _navigated = false;

  final items = <OnboardingItem>[
    OnboardingItem(
      image: AppImages.frame1,
      titlePrefix: AppStrings.onb1TitlePrefix,
      titleHighlight: AppStrings.onb1TitleHighlight,
      titleSuffix: AppStrings.onb1TitleSuffix,
      subtitle: AppStrings.onb1Subtitle,
      optionLeft: AppStrings.onb1OptLeft,
      optionRight: AppStrings.onb1OptRight,
    ),
    OnboardingItem(
      image: AppImages.frame2,
      titlePrefix: AppStrings.onb2TitlePrefix,
      titleHighlight: AppStrings.onb2TitleHighlight,
      titleSuffix: AppStrings.onb2TitleSuffix,
      subtitle: AppStrings.onb2Subtitle,
      optionLeft: AppStrings.onb2OptLeft,
      optionRight: AppStrings.onb2OptRight,
    ),
    OnboardingItem(
      image: AppImages.frame3,
      titlePrefix: AppStrings.onb3TitlePrefix,
      titleHighlight: AppStrings.onb3TitleHighlight,
      titleSuffix: AppStrings.onb3TitleSuffix,
      subtitle: AppStrings.onb3Subtitle,
      optionLeft: AppStrings.onb3OptLeft,
      optionRight: AppStrings.onb3OptRight,
    ),
  ];

  void onPageChanged(int index) {
    page.value = index;
    if (index == items.length - 1 && !_navigated) {
      // Slight delay to let the page settle visually
      Future.delayed(const Duration(milliseconds: 300), () {
        if (!_navigated && page.value == items.length - 1) {
          _navigated = true;
          Get.offAllNamed(AppRoutes.login);
        }
      });
    }
  }

  void next() {
    if (page.value < items.length - 1) {
      pageController.animateToPage(
        page.value + 1,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  void back() {
    if (page.value > 0) {
      pageController.animateToPage(
        page.value - 1,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
