import 'package:get/get.dart';

class OlympiadController extends GetxController {
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    getOlympiadData();
  }
  void getOlympiadData() {
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
    });
  }
}