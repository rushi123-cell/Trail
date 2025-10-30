import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../../../utils/toast_util.dart';
import '../../../../utils/validators.dart';

class ForgotController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final loading = false.obs;

  String? validateEmail(String? v) => Validators.email(v);

  Future<void> submit() async {
    final form = formKey.currentState;
    if (form == null) return;
    if (!form.validate()) {
      ToastUtil.error('Please enter a valid email');
      return;
    }
    try {
      loading.value = true;
      await Future.delayed(const Duration(seconds: 1));
      loading.value = false;
      ToastUtil.success('Reset link sent');
      Get.toNamed(AppRoutes.newPassword);
    } catch (_) {
      loading.value = false;
      ToastUtil.error('Failed. Try again.');
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
