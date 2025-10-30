import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

enum LoadStatus { loading, error, done }

class SplashController extends GetxController {
  final status = LoadStatus.loading.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      status.value = LoadStatus.loading;
      await Future.delayed(const Duration(seconds: 2));
      status.value = LoadStatus.done;
      Get.offAllNamed(AppRoutes.onboarding);
    } catch (e) {
      errorMessage.value = 'Something went wrong. Please try again.';
      status.value = LoadStatus.error;
    }
  }

  Future<void> retry() async {
    await _bootstrap();
  }
}
