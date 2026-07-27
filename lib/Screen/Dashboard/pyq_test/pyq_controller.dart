import 'package:get/get.dart';

class PyqController extends GetxController {

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    loadData();
  }

  void loadData() {
    isLoading.value = false;
  }
}