import 'package:get/get.dart';
import 'olympiad_quiz_controller.dart';

class OlympiadQuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadQuizController>(() => OlympiadQuizController());
  }
}