import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'question_palette_model.dart';
import 'question_palette_repo.dart';

class QuestionController extends GetxController {
  final QuestionRepo repo = QuestionRepo();

  RxBool isLoading = false.obs;

  RxList<String> subjectList = <String>[].obs;

  RxList<SubjectQuestionModel> subjects = <SubjectQuestionModel>[].obs;
  RxString selectedLanguage = "English".obs;

  void changeLanguage() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Text(
                "A",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              title: const Text("English"),
              onTap: () {
                selectedLanguage.value = "English";
                Get.back();
              },
            ),

            ListTile(
              leading: const Text(
                "अ",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              title: const Text("Hindi"),
              onTap: () {
                selectedLanguage.value = "Hindi";
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> getQuestions({required Map<String, dynamic> requestData}) async {
    try {
      isLoading.value = true;

      subjectList.clear();
      subjects.clear();

      final data = await repo.getQuestions(requestData: requestData);

      subjectList.assignAll(data.map((e) => e.subjectTitle ?? ""));

      // for (var subject in data) {
      //   subjects.assignAll(data);
      // }

      subjects.assignAll(data);

      print("SUBJECT COUNT => ${subjectList.length}");
    } catch (e) {
      print("QUESTION ERROR => $e");

      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  // Future<void> saveAnswer({
  //   required String token,
  //   required int testId,
  //   required QuestionModel question,
  //   required int selectedOption,
  //   bool isFinalSubmit = false,
  // })

  // Future<void> saveAnswer({
  //   required String token,
  //   required int testId,
  //   required QuestionModel question,
  //   required int selectedOption,
  //   required int timeTaken,
  //   bool isFinalSubmit = false,
  // })async {
  //
  //   try {
  //
  //     await repo.saveMcqAnswer(
  //       requestData: {
  //         "PR_TOKEN": token,
  //           "PR_TEST_ID": testId,
  //           "PR_QUESTIONS": [
  //             {
  //               "PR_ID": question.id,
  //               "PR_TEST": question.testId,
  //               "PR_SUBJECT": question.subjectId,
  //               "PR_MARKS": question.marks,
  //               "PR_ANSWER": question.answer,
  //               "PR_SELECTED_OPTION": selectedOption + 1,
  //               "PR_TIME_TAKEN": timeTaken,
  //               "PR_IS_FINAL_SUBMIT": isFinalSubmit,
  //             }
  //           ]
  //         }
  //     );
  //
  //   } catch (e) {
  //     print(e);
  //   }
  // }

  Future<bool> saveAnswer({
    required String token,
    required int testId,
    required QuestionModel question,
    required int selectedOption,
    required int timeTaken,
    bool isFinalSubmit = false,
  }) async {
    try {
      await repo.saveMcqAnswer(
        requestData: {
          "PR_TOKEN": token,
          "PR_TEST_ID": testId,
          "PR_QUESTIONS": [
            {
              "PR_ID": question.id,
              "PR_TEST": question.testId,
              "PR_SUBJECT": question.subjectId,
              "PR_MARKS": question.marks,
              "PR_ANSWER": question.answer,
              "PR_SELECTED_OPTION": selectedOption + 1,
              "PR_TIME_TAKEN": timeTaken,
              "PR_IS_FINAL_SUBMIT": isFinalSubmit,
            },
          ],
        },
      );

      return true;
    } catch (e) {
      print("SAVE ANSWER ERROR => $e");

      return false;
    }
  }
}
