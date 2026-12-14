import 'package:get/get.dart';
import 'olympiad_detail_controller.dart';

class OlympiadDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadDetailController>(() => OlympiadDetailController());
  }
}