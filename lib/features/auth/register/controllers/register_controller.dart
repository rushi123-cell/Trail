import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../../../widgets/success_popup.dart';
import '../../../../utils/toast_util.dart';
import '../../../../utils/validators.dart';

class RegisterController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final loading = false.obs;
  final obscure = true.obs;
  final obscureConfirm = true.obs;
  final agreeTerms = false.obs;
  final countryCode = '+95'.obs; // dial code
  final countryFlag = '🇲🇲'.obs;

  String? validateRequired(String? v, {String field = 'This field'}) => Validators.required(v, field: field);
  String? validateEmail(String? v) => Validators.email(v);
  String? validatePassword(String? v) => Validators.password(v);
  String? validateConfirmPassword(String? v) {
    if (v == null || v.isEmpty) return 'Confirm password is required';
    if (v != passwordController.text) return 'Passwords do not match';
    return null;
  }

  void toggleObscure() => obscure.value = !obscure.value;
  void toggleObscureConfirm() => obscureConfirm.value = !obscureConfirm.value;
  void toggleTerms(bool? v) => agreeTerms.value = v ?? false;
  void setCountry(String code, String flag) {
    countryCode.value = code;
    countryFlag.value = flag;
  }

  Future<void> submit() async {
    final form = formKey.currentState;
    if (form == null) return;
    if (!form.validate()) {
      ToastUtil.error('Please fix the errors');
      return;
    }
    if (!agreeTerms.value) {
      ToastUtil.error('Please accept Terms & Conditions');
      return;
    }

    try {
      loading.value = true;
      await Future.delayed(const Duration(seconds: 1));
      loading.value = false;
      await SuccessPopup.show(
        message: 'You are successfully signup in to your account',
      );
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      loading.value = false;
      ToastUtil.error('Sign up failed. Please try again.');
    }
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
