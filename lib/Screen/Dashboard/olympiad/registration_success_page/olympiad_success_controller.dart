import 'package:get/get.dart';

import '../../../../app_route/app_pages.dart';

class OlympiadSuccessController extends GetxController {
  // Dynamic Registration ID (Aap API response se bhi yahan pass kar sakte hain)
  RxString registrationId = "WO-2026-8842".obs;
  RxString examTitle = "Science Olympiad 2026".obs;

  void goToHome() {
    Get.until((route) => Get.currentRoute == '/' || route.isFirst);
  }

  void viewOlympiadDetails() {
    Get.toNamed(Routes.OLYMPIAD_REGISTERED_DETAILS);
  }
}