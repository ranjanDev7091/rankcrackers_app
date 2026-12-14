import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../constants/rs_c.dart';
import '../../../../../widget/rs_t_i_b.dart';
import '../../../../../widget/styles/rs_style.dart';
import '../mcq_view_page/question_palette_bindings.dart';
import '../mcq_view_page/question_palette_view.dart';
import 'test_instruction_controller.dart';

class InstructionView extends GetView<InstructionController> {
const InstructionView({super.key});

@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F8),
      appBar: AppBar(
        backgroundColor: RSColor.cbtNewPrimary.withOpacity(0.4),
        elevation: 0,
        leading: InkWell(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,size: 20,
          ),
        ),
        centerTitle: true,
        title: RSText(
          "Instructions",
          style: TStyle.f16_B.styleWith(
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    RSColor.cbtNewPrimary.withOpacity(0.5),
                    RSColor.cbtGreenAccent.withOpacity(0.5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RSText(
                controller.test.prTitle ?? "" ,
                    style: TStyle.f18_B.styleWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  RSText(
                      "${controller.test.prCategory ?? ""} • ${controller.test.prSubCategory ?? ""}",
                    style: TStyle.f12_M.styleWith(
                      color: Colors.black.withOpacity(0.92),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView(
                children: [
                 // _instructionTile("Total Questions", "$totalQuestions"),
                  _instructionTile("Total Questions", "${controller.test.prQuestion ?? "0"}"),
                 // _instructionTile("Total Time", "$durationMinutes Minutes"),
                  _instructionTile("Total Time", "${controller.test.prDuration ?? "0"} Minutes"),
                  // _instructionTile("Marks Per Question", "1 Mark"),
                   _instructionTile("Marks Per Question", "+1"),
                   _instructionTile("Negative Mark", "1/4"),
                   //_instructionTile("Negative Marking", "No"),

                  // _instructionTile(
                  //   "Marks Per Question",
                  //   "$marks Marks",
                  // ),
                  //
                  // _instructionTile(
                  //   "Negative Marking",
                  //   negativeMarks == 0
                  //       ? "No"
                  //       : "-$negativeMarks",
                  // ),
                  // _instructionTile("Language", "English / Hindi"),
                  Obx(
                    () => InkWell(
                      onTap: _showLanguageSheet,
                      child: _instructionTile(
                        "Language",
                        controller.selectedLanguage.value,
                        isLanguage: true,
                      ),
                    ),
                  ),

                  _instructionTile("Mode", "Practice Test"),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: RSColor.cbtTeal.withOpacity(0.08),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText(
                          "Important Instructions",
                          style: TStyle.f16_B.styleWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xff1B1B1B),
                          ),
                        ),
                        const SizedBox(height: 10),
                        _point("All questions are compulsory."),
                        _point(
                          "Read each question carefully before answering.",
                        ),
                        _point("You can change your answer before submission."),
                        _point("Submit test before time ends."),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: RSColor.cbtNewPrimary.withOpacity(0.8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                onPressed: () async {
                  // Get.toNamed(
                  //     Routes.QUESTION_PALETTE,
                  //    );

                  Get.to(
                        () => QuizViewPage(
                          examTitle: "",
                      subExamTitle:"",
                      testTitle:controller.test.prTitle ?? "",
                     // totalQuestions: totalQuestions,
                      testId: controller.test.prId ?? 0,
                      language: controller.selectedLanguage.value,
                          subCategoryId:controller.test.prSubCategory ?? 0,
                          examDuration: controller.test.prDuration ?? "",

                    ),
                    binding: QuestionPaletteBinding(),
                  );


                },

                child: RSText(
                  "Test",
                  style: TStyle.f14_B.styleWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _instructionTile(
    String title,
    String value, {
    bool isLanguage = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Expanded(
            child: RSText(
              title,
              style: TStyle.f14_B.styleWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xff1B1B1B),
              ),
            ),
          ),
          RSText(
            value,
            style: TStyle.f12_M.styleWith(
              color: RSColor.cbtTeal,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (isLanguage) ...[
            const SizedBox(width: 8),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: RSColor.cbtTeal,
              size: 22,
            ),
          ],
        ],
      ),
    );
  }

  Widget _point(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 5),
            child: Icon(Icons.circle, size: 7),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RSText(
              text,
              style: TStyle.f12_M.styleWith(
                color: Colors.black.withOpacity(0.70),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),

        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             RSText(
              "Select Language",
              style: TStyle.f16_B.styleWith(
                  fontWeight: FontWeight.w600 )
            ),

            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("English"),
              onTap: () {
                controller.changeLanguage("English");
              },
            ),

            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Hindi"),
              onTap: () {
                controller.changeLanguage("Hindi");
              },
            ),
          ],
        ),
      ),
    );
  }
}
