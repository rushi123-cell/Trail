import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_gradients.dart';
import '../../../../utils/app_images.dart';
import '../../../../utils/app_strings.dart';
import '../../../../widgets/app_gradient_button.dart';
import '../controllers/forgot_controller.dart';

class ForgotView extends GetView<ForgotController> {
  const ForgotView({super.key});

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
              height: media.size.height * (keyboardOpen ? 0.4 : 0.6),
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
                  offset: Offset(0, keyboardOpen ? -36 : -52),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 30, 20, 24),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Forget Password',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "We've got the easiest way out of the hardcore.",
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 18),
                            TextFormField(
                              controller: controller.emailController,
                              validator: controller.validateEmail,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: 'Email',
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: Image.asset(AppImages.email, width: 20, height: 20),
                                ),
                                prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(color: AppColors.textSecondary.withOpacity(0.15), width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(color: AppColors.primary, width: 1),
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Obx(() => AppGradientButton(
                                  label: controller.loading.value ? 'Processing...' : 'Send',
                                  onPressed: controller.loading.value ? () {} : controller.submit,
                                  enabled: !controller.loading.value,
                                )),
                            const SizedBox(height: 18),
                            Row(
                              children: const [
                                Expanded(child: _Divider()),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                  child: Text('Or', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                ),
                                Expanded(child: _Divider()),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Back to log in? ',
                                  style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                                ),
                                GestureDetector(
                                  onTap: () => Get.back(),
                                  child: const Text(
                                    'Login!',
                                    style: TextStyle(color: AppColors.primary, fontSize: 14, fontWeight: FontWeight.w700),
                                  ),
                                )
                              ],
                            )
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

class _Divider extends StatelessWidget {
  const _Divider();
  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.textSecondary.withOpacity(0.2));
  }
}
