import 'package:get/get.dart';

class OlympiadRegisteredDetailsController extends GetxController {
  // Aap yahan API ya arguments se registration ID aur details fetch kar sakte hain
  RxString registrationId = "WO-2026-8842".obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Fetch data if needed
  }
}