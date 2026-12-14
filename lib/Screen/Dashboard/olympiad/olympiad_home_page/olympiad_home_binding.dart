import 'package:get/get.dart';
import 'olympiad_home_controller.dart';
class OlympiadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadController>(() => OlympiadController());
  }
}