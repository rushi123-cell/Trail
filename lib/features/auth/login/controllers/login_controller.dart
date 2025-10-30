import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../../../widgets/success_popup.dart';
import '../../../../utils/toast_util.dart';
import '../../../../utils/validators.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final loading = false.obs;
  final obscure = true.obs;

  String? validateEmail(String? v) => Validators.email(v);
  String? validatePassword(String? v) => Validators.password(v);

  Future<void> submit() async {
    final form = formKey.currentState;
    if (form == null) return;
    if (!form.validate()) {
      ToastUtil.error('Please fix the errors');
      return;
    }

    try {
      loading.value = true;
      await Future.delayed(const Duration(seconds: 1));
      loading.value = false;
      await SuccessPopup.show(
        message: 'You are successfully login in to your account',
      );
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      loading.value = false;
      ToastUtil.error('Login failed. Please try again.');
    }
  }

  void toggleObscure() => obscure.value = !obscure.value;

  void goForgotPassword() {
    Get.toNamed(AppRoutes.forgot);
  }

  void goRegister() {
    Get.toNamed(AppRoutes.register);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
