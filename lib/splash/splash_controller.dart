import 'package:get/get.dart';

import '../../app_route/app_pages.dart';
import '../../db/cache/preference_handler.dart';
import '../../utils/rs_s_s.dart';
class SplashController extends GetxController {

  @override
  void onReady() {
    super.onReady();
    navigateToView();
  }

  Future<void> navigateToView() async {
    Future.delayed(const Duration(seconds: 1), () async {
      if (await prefHandler.isLogIn()) {
          //Get.offAllNamed(Routes.HOME_MOBILE);
          Get.offAllNamed(Routes.DASHBOARD);
      } else {
        Get.toNamed(Routes.REGISTER);
        // Get.toNamed(Routes.WEBSITE);
      }
    });
  }
}
