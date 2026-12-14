import 'package:get/get.dart';
import 'olympiad_result_controller.dart';

class OlympiadResultBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadResultController>(() => OlympiadResultController());
  }
}