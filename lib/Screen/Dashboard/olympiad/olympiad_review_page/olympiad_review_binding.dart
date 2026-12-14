import 'package:get/get.dart';
import 'olympiad_review_controller.dart';

class OlympiadReviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadReviewController>(() => OlympiadReviewController());
  }
}