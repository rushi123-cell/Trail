import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/app_strings.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              hintText: 'Search',
              onChanged: (_) {},
            ),
            const SizedBox(height: 16),
            Obx(() => Text('Count: ${controller.counter.value}')),
            const SizedBox(height: 8),
            AppButton(
              label: 'Increment',
              onPressed: controller.increment,
            ),
          ],
        ),
      ),
    );
  }
}
