import 'package:get/get.dart';
import 'olympiad_success_controller.dart';

class OlympiadSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadSuccessController>(() => OlympiadSuccessController());
  }
}