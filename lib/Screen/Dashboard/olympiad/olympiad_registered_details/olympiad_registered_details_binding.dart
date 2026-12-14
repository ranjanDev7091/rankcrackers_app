import 'package:get/get.dart';
import 'olympiad_registered_details_controller.dart';

class OlympiadRegisteredDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadRegisteredDetailsController>(() => OlympiadRegisteredDetailsController());
  }
}