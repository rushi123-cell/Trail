import 'package:get/get.dart';
import '../features/home/bindings/home_binding.dart';
import '../features/home/views/home_view.dart';
import '../features/splash/bindings/splash_binding.dart';
import '../features/splash/views/splash_view.dart';
import '../features/onboarding/bindings/onboarding_binding.dart';
import '../features/onboarding/views/onboarding_view.dart';
import '../features/auth/login/bindings/login_binding.dart';
import '../features/auth/login/views/login_view.dart';
import '../features/auth/register/bindings/register_binding.dart';
import '../features/auth/register/views/register_view.dart';
import '../features/auth/forgot/bindings/forgot_binding.dart';
import '../features/auth/forgot/views/forgot_view.dart';
import '../features/auth/new_password/bindings/new_password_binding.dart';
import '../features/auth/new_password/views/new_password_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.forgot,
      page: () => const ForgotView(),
      binding: ForgotBinding(),
    ),
    GetPage(
      name: AppRoutes.newPassword,
      page: () => const NewPasswordView(),
      binding: NewPasswordBinding(),
    ),
  ];
}
