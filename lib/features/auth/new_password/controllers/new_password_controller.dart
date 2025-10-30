import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../../../utils/toast_util.dart';
import '../../../../utils/validators.dart';

class NewPasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final loading = false.obs;
  final obscure = true.obs;
  final obscureConfirm = true.obs;

  String? validatePassword(String? v) => Validators.password(v);
  String? validateConfirm(String? v) {
    if (v == null || v.isEmpty) return 'Confirm password is required';
    if (v != passwordController.text) return 'Passwords do not match';
    return null;
  }

  void toggleObscure() => obscure.value = !obscure.value;
  void toggleObscureConfirm() => obscureConfirm.value = !obscureConfirm.value;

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
      ToastUtil.success('Password changed');
      // Unfocus keyboard to detach from text fields before navigating,
      // avoiding controller updates after disposal.
      FocusManager.instance.primaryFocus?.unfocus();
      await Future.delayed(const Duration(milliseconds: 50));
      Get.offAllNamed(AppRoutes.login);
    } catch (_) {
      loading.value = false;
      ToastUtil.error('Failed. Try again.');
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
