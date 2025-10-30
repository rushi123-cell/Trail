import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:country_picker/country_picker.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_gradients.dart';
import '../../../../utils/app_images.dart';
import '../../../../utils/app_strings.dart';
import '../../../../widgets/app_gradient_button.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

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
              height: media.size.height * (keyboardOpen ? 0.24 : 0.3),
              width: double.infinity,
              decoration: const BoxDecoration(gradient: AppGradients.splash),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: Image.asset(
                            AppImages.back,
                            width: 24,
                            height: 24,
                          ),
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
                    height: keyboardOpen ? 40 : 90,
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.white.withOpacity(0.9),
                              Colors.white,
                            ],
                            stops: const [0.0, 0.6, 1.0],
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
                padding: EdgeInsets.fromLTRB(
                  0,
                  0,
                  0,
                  16 + media.viewInsets.bottom,
                ),
                child: Transform.translate(
                  offset: Offset(0, keyboardOpen ? -28 : -70),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 30, 20, 24),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Sign-Up',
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
                            Row(
                              children: [
                                Expanded(
                                  child: _LabeledField(
                                    hint: 'First Name',
                                    controller:
                                        controller.firstNameController,
                                    validator: (v) =>
                                        controller.validateRequired(
                                          v,
                                          field: 'First name',
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _LabeledField(
                                    hint: 'Last Name',
                                    controller: controller.lastNameController,
                                    validator: (v) =>
                                        controller.validateRequired(
                                          v,
                                          field: 'Last name',
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _LabeledField(
                              hint: 'Email',
                              controller: controller.emailController,
                              validator: controller.validateEmail,
                              prefixAsset: AppImages.email,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 12),
                            _LabeledField(
                              hint: 'Phone No.',
                              controller: controller.phoneController,
                              validator: (v) => controller.validateRequired(
                                v,
                                field: 'Phone',
                              ),
                              keyboardType: TextInputType.phone,
                              prefix: Obx(() => GestureDetector(
                                    onTap: () => _pickCountryCode(context, controller),
                                    child: Container(
                                      margin: const EdgeInsets.only(left: 8, right: 8),
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(24),
                                        border: Border.all(color: AppColors.textSecondary.withOpacity(0.15)),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(controller.countryFlag.value, style: const TextStyle(fontSize: 16)),
                                          const SizedBox(width: 6),
                                          Text(
                                            controller.countryCode.value,
                                            style: const TextStyle(
                                              color: AppColors.textPrimary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )),
                            ),
                            const SizedBox(height: 12),
                            Obx(
                              () => _LabeledField(
                                hint: 'Passwords',
                                controller: controller.passwordController,
                                validator: controller.validatePassword,
                                prefixAsset: AppImages.password,
                                obscure: controller.obscure.value,
                                onToggleObscure: controller.toggleObscure,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Obx(
                              () => _LabeledField(
                                hint: 'Confirm Passwords',
                                controller:
                                    controller.confirmPasswordController,
                                validator: controller.validateConfirmPassword,
                                prefixAsset: AppImages.password,
                                obscure: controller.obscureConfirm.value,
                                onToggleObscure:
                                    controller.toggleObscureConfirm,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Obx(
                              () => GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => controller.toggleTerms(
                                  !controller.agreeTerms.value,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        color: controller.agreeTerms.value
                                            ? AppColors.primary
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(
                                          6,
                                        ),
                                        border: Border.all(
                                          color: AppColors.primary,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: controller.agreeTerms.value
                                          ? const Icon(
                                              Icons.check,
                                              size: 14,
                                              color: Colors.white,
                                            )
                                          : null,
                                    ),
                                    const SizedBox(width: 10),
                                    const Expanded(
                                      child: Text(
                                        'Terms & Conditions',
                                        style: TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Obx(
                              () => AppGradientButton(
                                label: controller.loading.value
                                    ? 'Processing...'
                                    : 'Sign-Up',
                                onPressed: controller.loading.value
                                    ? () {}
                                    : controller.submit,
                                enabled: !controller.loading.value,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: const [
                                Expanded(child: _Divider()),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Text(
                                    'Or',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                Expanded(child: _Divider()),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Already have an account? ",
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 14,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => Get.back(),
                                  child: const Text(
                                    'Login!',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _pickCountryCode(BuildContext context, RegisterController controller) async {
  showCountryPicker(
    context: context,
    showPhoneCode: true,
    onSelect: (Country c) {
      controller.setCountry('+${c.phoneCode}', c.flagEmoji);
    },
  );
}

class _LabeledField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? prefixAsset;
  final Widget? prefix;
  final bool obscure;
  final VoidCallback? onToggleObscure;
  final TextInputType? keyboardType;

  const _LabeledField({
    required this.hint,
    required this.controller,
    this.validator,
    this.prefixAsset,
    this.prefix,
    this.obscure = false,
    this.onToggleObscure,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        prefixIcon: prefix != null
            ? Padding(
                padding: const EdgeInsets.only(left: 8, right: 6),
                child: prefix,
              )
            : (prefixAsset == null
                  ? null
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Image.asset(prefixAsset!, width: 20, height: 20),
                    )),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        suffixIcon: onToggleObscure == null
            ? null
            : IconButton(
                onPressed: onToggleObscure,
                icon: Icon(
                  obscure ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.textSecondary,
                ),
              ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: AppColors.textSecondary.withOpacity(0.15),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1),
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      color: AppColors.textSecondary.withOpacity(0.2),
    );
  }
}
