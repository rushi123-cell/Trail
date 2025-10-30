import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_gradients.dart';
import '../../../../utils/app_images.dart';
import '../../../../utils/app_strings.dart';
import '../../../../widgets/app_gradient_button.dart';
import '../controllers/new_password_controller.dart';

class NewPasswordView extends GetView<NewPasswordController> {
  const NewPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final keyboardOpen = media.viewInsets.bottom > 0;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            Container(
              height: media.size.height * (keyboardOpen ? 0.36 : 0.5),
              width: double.infinity,
              decoration: const BoxDecoration(gradient: AppGradients.splash),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: Image.asset(AppImages.back, width: 24, height: 24),
                        ),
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
                        const SizedBox(width: 24),
                      ],
                    ),
                  ),
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset(
                        AppImages.frame4,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        alignment: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: keyboardOpen ? 48 : 72,
                    child: IgnorePointer(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.white],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(0, 0, 0, 16 + media.viewInsets.bottom),
                child: Transform.translate(
                  offset: Offset(0, keyboardOpen ? -24 : -40),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 30, 20, 24),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'New Password',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Wow, You can change the passwords!',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Obx(() => TextFormField(
                                  controller: controller.passwordController,
                                  validator: controller.validatePassword,
                                  obscureText: controller.obscure.value,
                                  decoration: InputDecoration(
                                    hintText: 'Passwords',
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Image.asset(AppImages.password, width: 20, height: 20),
                                    ),
                                    prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                                    suffixIcon: IconButton(
                                      onPressed: controller.toggleObscure,
                                      icon: Icon(controller.obscure.value ? Icons.visibility_off : Icons.visibility, color: AppColors.textSecondary),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(color: AppColors.textSecondary.withOpacity(0.15), width: 1),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(color: AppColors.primary, width: 1),
                                    ),
                                  ),
                                )),
                            const SizedBox(height: 12),
                            Obx(() => TextFormField(
                                  controller: controller.confirmPasswordController,
                                  validator: controller.validateConfirm,
                                  obscureText: controller.obscureConfirm.value,
                                  decoration: InputDecoration(
                                    hintText: 'Confirm Passwords',
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Image.asset(AppImages.password, width: 20, height: 20),
                                    ),
                                    prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                                    suffixIcon: IconButton(
                                      onPressed: controller.toggleObscureConfirm,
                                      icon: Icon(controller.obscureConfirm.value ? Icons.visibility_off : Icons.visibility, color: AppColors.textSecondary),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(color: AppColors.textSecondary.withOpacity(0.15), width: 1),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(color: AppColors.primary, width: 1),
                                    ),
                                  ),
                                )),
                            const SizedBox(height: 18),
                            Obx(() => AppGradientButton(
                                  label: controller.loading.value ? 'Processing...' : 'Send',
                                  onPressed: controller.loading.value ? () {} : controller.submit,
                                  enabled: !controller.loading.value,
                                )),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
