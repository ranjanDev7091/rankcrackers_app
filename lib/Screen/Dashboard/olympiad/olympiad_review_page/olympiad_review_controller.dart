import 'package:get/get.dart';
import '../olympiad_quiz/olympiad_quiz_controller.dart';

class OlympiadReviewController extends GetxController {
  late OlympiadQuizController quizController;

  RxBool isFilterMarkedOnly = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Check if OlympiadQuizController is registered, otherwise lazyPut it
    if (Get.isRegistered<OlympiadQuizController>()) {
      quizController = Get.find<OlympiadQuizController>();
    } else {
      quizController = Get.put(OlympiadQuizController());
    }
  }

  void toggleFilter(bool markedOnly) {
    isFilterMarkedOnly.value = markedOnly;
  }

  // Specific question par wapas quiz screen mein jaane ke liye
  void openQuestion(int index) {
    quizController.jumpToQuestion(index);
    Get.back(); // Close review screen and go back to quiz at that index
  }

  void closeReview() {
    Get.back();
  }
}