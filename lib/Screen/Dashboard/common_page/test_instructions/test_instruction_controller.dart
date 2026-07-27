import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../common_loader.dart';
import '../mcq_view_page/question_palette_bindings.dart';
import '../mcq_view_page/question_palette_view.dart';
import '../test_list/test_list_model.dart';

class InstructionController extends GetxController {

  late TestListModel test;

  late String parentExam;

  late String subExam;

  RxString selectedLanguage = "English".obs;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments as Map<String, dynamic>;

    test = args["test"] as TestListModel;
    parentExam = args["parentExam"] as String;
    subExam = args["subExam"] as String;
  }

  void changeLanguage(String language) {
    selectedLanguage.value = language;
    Get.back();
  }

  Future<void> startTest() async {

    CommonLoader.show();

    await Future.delayed(
      const Duration(milliseconds: 300),
    );

    CommonLoader.hide();

    Get.to(
          () => QuizViewPage(
        examTitle: parentExam,
        subExamTitle: subExam,
        testTitle: test.prTitle ?? "",
        testId: test.prId ?? 0,
        subCategoryId: test.prSubCategory ?? 0,
        language: selectedLanguage.value,
            examDuration: test.prDuration ?? "",
      ),
      binding: QuestionPaletteBinding(),
    );
  }
}