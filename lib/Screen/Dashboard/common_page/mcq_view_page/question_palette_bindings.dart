import 'package:get/get.dart';
import 'question_palette_controller.dart';

class  QuestionPaletteBinding extends Bindings{
  @override
  void dependencies() {
   Get.lazyPut<QuestionController>(() =>QuestionController());
  }

}