import 'package:get/get.dart';
import 'olympiad_instructions_controller.dart';

class OlympiadInstructionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadInstructionsController>(() => OlympiadInstructionsController());
  }
}