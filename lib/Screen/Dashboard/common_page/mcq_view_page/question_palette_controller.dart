// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'question_palette_model.dart';
// import 'question_palette_repo.dart';
//
// class QuestionController extends GetxController {
//   final QuestionRepo repo = QuestionRepo();
//
//   RxBool isLoading = false.obs;
//
//   RxList<String> subjectList = <String>[].obs;
//
//   RxList<SubjectQuestionModel> subjects = <SubjectQuestionModel>[].obs;
//   RxString selectedLanguage = "English".obs;
//
//   void changeLanguage() {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.all(16),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               leading: const Text(
//                 "A",
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//               title: const Text("English"),
//               onTap: () {
//                 selectedLanguage.value = "English";
//                 Get.back();
//               },
//             ),
//
//             ListTile(
//               leading: const Text(
//                 "अ",
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//               title: const Text("Hindi"),
//               onTap: () {
//                 selectedLanguage.value = "Hindi";
//                 Get.back();
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> getQuestions({required Map<String, dynamic> requestData}) async {
//     try {
//       isLoading.value = true;
//
//       subjectList.clear();
//       subjects.clear();
//
//       final data = await repo.getQuestions(requestData: requestData);
//
//       subjectList.assignAll(data.map((e) => e.subjectTitle ?? ""));
//
//       // for (var subject in data) {
//       //   subjects.assignAll(data);
//       // }
//
//       subjects.assignAll(data);
//
//       print("SUBJECT COUNT => ${subjectList.length}");
//     } catch (e) {
//       print("QUESTION ERROR => $e");
//
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }
//   // Future<void> saveAnswer({
//   //   required String token,
//   //   required int testId,
//   //   required QuestionModel question,
//   //   required int selectedOption,
//   //   bool isFinalSubmit = false,
//   // })
//
//   // Future<void> saveAnswer({
//   //   required String token,
//   //   required int testId,
//   //   required QuestionModel question,
//   //   required int selectedOption,
//   //   required int timeTaken,
//   //   bool isFinalSubmit = false,
//   // })async {
//   //
//   //   try {
//   //
//   //     await repo.saveMcqAnswer(
//   //       requestData: {
//   //         "PR_TOKEN": token,
//   //           "PR_TEST_ID": testId,
//   //           "PR_QUESTIONS": [
//   //             {
//   //               "PR_ID": question.id,
//   //               "PR_TEST": question.testId,
//   //               "PR_SUBJECT": question.subjectId,
//   //               "PR_MARKS": question.marks,
//   //               "PR_ANSWER": question.answer,
//   //               "PR_SELECTED_OPTION": selectedOption + 1,
//   //               "PR_TIME_TAKEN": timeTaken,
//   //               "PR_IS_FINAL_SUBMIT": isFinalSubmit,
//   //             }
//   //           ]
//   //         }
//   //     );
//   //
//   //   } catch (e) {
//   //     print(e);
//   //   }
//   // }
//
//   Future<bool> saveAnswer({
//     required String token,
//     required int testId,
//     required QuestionModel question,
//     required int selectedOption,
//     required int timeTaken,
//     bool isFinalSubmit = false,
//   }) async {
//     try {
//       await repo.saveMcqAnswer(
//         requestData: {
//           "PR_TOKEN": token,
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
//             },
//           ],
//         },
//       );
//
//       return true;
//     } catch (e) {
//       print("SAVE ANSWER ERROR => $e");
//
//       return false;
//     }
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:stop_watch_timer/stop_watch_timer.dart';
// import 'question_palette_model.dart';
// import 'question_palette_repo.dart';
// import 'package:rank_crackers/db/cache/preference_handler.dart';
// import '../../../../app_route/app_pages.dart';
// import '../../../../utils/rs_l_t_s_am.dart';
//
// class QuestionController extends GetxController {
//   final QuestionRepo repo = QuestionRepo();
//
//   RxBool isLoading = false.obs;
//   RxList<String> subjectList = <String>[].obs;
//   RxList<SubjectQuestionModel> subjects = <SubjectQuestionModel>[].obs;
//   RxString selectedLanguage = "English".obs;
//
//   late StopWatchTimer examTimer;
//   late StopWatchTimer questionTimer;
//
//   final RxInt selectedSubjectIndex = 0.obs;
//   final RxInt currentQuestionIndex = 0.obs;
//   final RxInt globalQuestionNumber = 1.obs;
//
//   final RxMap<int, List<RxInt>> subjectAnswers = <int, List<RxInt>>{}.obs;
//   final RxMap<int, int> subjectCurrentQuestion = <int, int>{}.obs;
//
//   final List<QuestionModel> allQuestions = [];
//   final List<RxInt> allAnswers = [];
//
//   bool isSubmitting = false;
//   final Set<int> submittedSections = {};
//
//   int testId = 0;
//   int subCategoryId = 0;
//   int totalExamDurationInMs = 0; // Naya variable add kiya
//
//   void initQuiz({
//     required int tId,
//     required int subCatId,
//     required String duration,
//   }) {
//     testId = tId;
//     subCategoryId = subCatId;
//
//     // Total time ko milliseconds mein convert karke save kar liya
//     int mins = int.tryParse(duration) ?? 30;
//     totalExamDurationInMs = StopWatchTimer.getMilliSecFromMinute(mins);
//
//     examTimer = StopWatchTimer(
//       mode: StopWatchMode.countDown,
//       presetMillisecond: totalExamDurationInMs,
//       onEnded: () {
//         print("EXAM TIMER END");
//         autoSubmitFromTimer();
//       },
//     );
//
//     questionTimer = StopWatchTimer(mode: StopWatchMode.countUp);
//
//     loadQuestions();
//
//     examTimer.onStartTimer();
//     questionTimer.onStartTimer();
//   }
//
//   @override
//   void onClose() {
//     examTimer.dispose();
//     questionTimer.dispose();
//     super.onClose();
//   }
//
//   Future<void> loadQuestions() async {
//     final token = await prefHandler.getLoginToken();
//
//     await _getQuestions(
//       requestData: {
//         "CBT_REQUEST_DATA": {
//           "PR_TOKEN": token ?? "",
//           "PR_SUB_CATEGORY": subCategoryId,
//           "PR_TEST": testId,
//         },
//       },
//     );
//
//     subjectAnswers.clear();
//     allQuestions.clear();
//     allAnswers.clear();
//
//     for (int i = 0; i < subjects.length; i++) {
//       subjectAnswers[i] = List.generate(
//         subjects[i].questions.length,
//         (_) => (-1).obs,
//       );
//
//       allQuestions.addAll(subjects[i].questions);
//       allAnswers.addAll(
//         List.generate(subjects[i].questions.length, (_) => (-1).obs),
//       );
//     }
//   }
//
//   Future<void> _getQuestions({
//     required Map<String, dynamic> requestData,
//   }) async {
//     try {
//       isLoading.value = true;
//       subjectList.clear();
//       subjects.clear();
//
//       final data = await repo.getQuestions(requestData: requestData);
//
//       subjectList.assignAll(data.map((e) => e.subjectTitle ?? ""));
//       subjects.assignAll(data);
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void resetQuestionTimer() {
//     questionTimer.onStopTimer();
//     questionTimer.onResetTimer();
//     questionTimer.onStartTimer();
//   }
//
//   void selectSubject(int index, {required VoidCallback onSectionNotSubmitted}) {
//     if (index > selectedSubjectIndex.value &&
//         !submittedSections.contains(selectedSubjectIndex.value)) {
//       onSectionNotSubmitted();
//       return;
//     }
//
//     selectedSubjectIndex.value = index;
//     currentQuestionIndex.value = subjectCurrentQuestion[index] ?? 0;
//
//     int questionNo = 1;
//     for (int i = 0; i < index; i++) {
//       questionNo += subjects[i].questions.length;
//     }
//     globalQuestionNumber.value = questionNo;
//   }
//
//   void goToPreviousSubject({required VoidCallback onSectionNotSubmitted}) {
//     if (selectedSubjectIndex.value > 0) {
//       selectSubject(
//         selectedSubjectIndex.value - 1,
//         onSectionNotSubmitted: onSectionNotSubmitted,
//       );
//     }
//   }
//
//   void goToNextSubject({required VoidCallback onSectionNotSubmitted}) {
//     if (selectedSubjectIndex.value < subjectList.length - 1) {
//       selectSubject(
//         selectedSubjectIndex.value + 1,
//         onSectionNotSubmitted: onSectionNotSubmitted,
//       );
//     }
//   }
//
//   void goToQuestion(int globalIndex) {
//     int runningIndex = 0;
//     for (int subject = 0; subject < subjects.length; subject++) {
//       final questions = subjects[subject].questions;
//       if (globalIndex < runningIndex + questions.length) {
//         selectedSubjectIndex.value = subject;
//         currentQuestionIndex.value = globalIndex - runningIndex;
//         subjectCurrentQuestion[selectedSubjectIndex.value] =
//             currentQuestionIndex.value;
//         globalQuestionNumber.value = globalIndex + 1;
//         resetQuestionTimer();
//         Get.back();
//         if (Get.isOverlaysOpen) Get.back();
//         return;
//       }
//       runningIndex += questions.length;
//     }
//   }
//
//   void goToPreviousQuestion() {
//     if (currentQuestionIndex.value > 0) {
//       currentQuestionIndex.value--;
//       subjectCurrentQuestion[selectedSubjectIndex.value] =
//           currentQuestionIndex.value;
//       if (globalQuestionNumber.value > 1) globalQuestionNumber.value--;
//       resetQuestionTimer();
//       return;
//     }
//     if (selectedSubjectIndex.value > 0) {
//       selectedSubjectIndex.value--;
//       currentQuestionIndex.value =
//           subjects[selectedSubjectIndex.value].questions.length - 1;
//       globalQuestionNumber.value--;
//       resetQuestionTimer();
//     }
//   }
//
//   void goToNextQuestion({
//     bool autoMove = false,
//     required VoidCallback onShowFinalSubmitDialog,
//     required VoidCallback onShowSubmitSectionDialog,
//   }) {
//     if (currentQuestionIndex.value <
//         subjects[selectedSubjectIndex.value].questions.length - 1) {
//       currentQuestionIndex.value++;
//       subjectCurrentQuestion[selectedSubjectIndex.value] =
//           currentQuestionIndex.value;
//       globalQuestionNumber.value++;
//       resetQuestionTimer();
//     } else {
//       final isLastSubject = selectedSubjectIndex.value == subjects.length - 1;
//       if (!isLastSubject) {
//         handleBottomButton(
//           onShowSubmitSectionDialog: onShowSubmitSectionDialog,
//           onShowFinalSubmitDialog: onShowFinalSubmitDialog,
//         );
//       } else {
//         if (autoMove) {
//           onShowFinalSubmitDialog();
//         } else {
//           Get.snackbar(
//             "Completed",
//             "You have reached the last question",
//             snackPosition: SnackPosition.BOTTOM,
//             backgroundColor: const Color(0xFF009688),
//             colorText: Colors.white,
//             margin: const EdgeInsets.all(12),
//             borderRadius: 12,
//             duration: const Duration(seconds: 2),
//           );
//         }
//       }
//     }
//   }
//
//   void handleBottomButton({
//     required VoidCallback onShowSubmitSectionDialog,
//     required VoidCallback onShowFinalSubmitDialog,
//   }) {
//     final isLastQuestion =
//         currentQuestionIndex.value ==
//         subjects[selectedSubjectIndex.value].questions.length - 1;
//     final isLastSubject = selectedSubjectIndex.value == subjects.length - 1;
//
//     if (!isLastQuestion) {
//       goToNextQuestion(
//         onShowFinalSubmitDialog: onShowFinalSubmitDialog,
//         onShowSubmitSectionDialog: onShowSubmitSectionDialog,
//       );
//       return;
//     }
//
//     if (!isLastSubject) {
//       onShowSubmitSectionDialog();
//       return;
//     }
//
//     onShowFinalSubmitDialog();
//   }
//
//   Future<void> updateAndSaveAnswer(
//     QuestionModel question,
//     int selectedOption,
//     int qIndex,
//     int globalIndex,
//   ) async {
//     subjectAnswers[selectedSubjectIndex.value]![qIndex].value = selectedOption;
//     allAnswers[globalIndex + qIndex].value = selectedOption;
//
//     final token = await prefHandler.getLoginToken();
//     await _saveAnswerCall(
//       token: token ?? "",
//       testId: testId,
//       question: question,
//       selectedOption: selectedOption,
//       timeTaken: questionTimer.rawTime.value ~/ 1000,
//       isFinalSubmit: false,
//     );
//   }
//
//   Future<bool> _saveAnswerCall({
//     required String token,
//     required int testId,
//     required QuestionModel question,
//     required int selectedOption,
//     required int timeTaken,
//     bool isFinalSubmit = false,
//   }) async {
//     try {
//       await repo.saveMcqAnswer(
//         requestData: {
//           "PR_TOKEN": token,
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
//             },
//           ],
//         },
//       );
//       return true;
//     } catch (e) {
//       print("SAVE ANSWER ERROR => $e");
//       return false;
//     }
//   }
//
//   void autoSubmitFromTimer() {
//     if (isSubmitting) return;
//     RSLTSAM.showSnack(
//       title: "Time Over",
//       message: "Your test has been submitted automatically.",
//     );
//     Future.delayed(const Duration(milliseconds: 300), () {
//       submitQuiz();
//     });
//   }
//
//   Future<void> submitQuiz() async {
//     if (isSubmitting) return;
//     isSubmitting = true;
//
//     final token = await prefHandler.getLoginToken();
//     QuestionModel? finalQuestion;
//     int finalAnswer = -1;
//
//     outer:
//     for (int subjectIndex = 0; subjectIndex < subjects.length; subjectIndex++) {
//       final questions = subjects[subjectIndex].questions;
//       final answers = subjectAnswers[subjectIndex]!;
//       for (int i = 0; i < questions.length; i++) {
//         if (answers[i].value != -1) {
//           finalQuestion = questions[i];
//           finalAnswer = answers[i].value;
//           break outer;
//         }
//       }
//     }
//
//     // if (finalQuestion == null) {
//     //   isSubmitting = false;
//     //   Get.snackbar("Alert", "Please answer at least one question.");
//     //   return;
//     // }
//     //
//     // await _saveAnswerCall(
//     //   token: token ?? "",
//     //   testId: testId,
//     //   question: finalQuestion,
//     //   selectedOption: finalAnswer,
//     //   timeTaken: questionTimer.rawTime.value ~/ 1000,
//     //   isFinalSubmit: true,
//     // );
//     //
//     // examTimer.onStopTimer();
//     // questionTimer.onStopTimer();
//     //
//     // Get.offNamed(
//     //   Routes.RESULT_VIEW,
//     //   arguments: {"testId": testId, "token": token},
//     // );
//     // isSubmitting = false;
//
//     if (finalQuestion == null) {
//       isSubmitting = false;
//       Get.snackbar("Alert", "Please answer at least one question.");
//       return;
//     }
//
//     int remainingTimeInMs = examTimer.rawTime.value;
//     int totalTimeTakenInMs = totalExamDurationInMs - remainingTimeInMs;
//     int totalTimeTakenInSeconds = totalTimeTakenInMs ~/ 1000;
//
//     await _saveAnswerCall(
//       token: token ?? "",
//       testId: testId,
//       question: finalQuestion,
//       selectedOption: finalAnswer,
//       timeTaken: totalTimeTakenInSeconds,
//       isFinalSubmit: true,
//     );
//
//     examTimer.onStopTimer();
//     questionTimer.onStopTimer();
//
//     Get.offNamed(Routes.RESULT_VIEW, arguments: {"testId": testId, "token": token});
//     isSubmitting = false;
//   }
//
//
//   int get attemptedCount {
//     int total = 0;
//     subjectAnswers.forEach((_, answers) {
//       total += answers.where((e) => e.value != -1).length;
//     });
//     return total;
//   }
//
//   int get skippedCount {
//     int totalQuestions = 0;
//     for (final subject in subjects) {
//       totalQuestions += subject.questions.length;
//     }
//     return totalQuestions - attemptedCount;
//   }
//
//   int get totalQuestions =>
//       subjects.fold(0, (sum, subject) => sum + subject.questions.length);
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'question_palette_model.dart';
import 'question_palette_repo.dart';
import 'package:rank_crackers/db/cache/preference_handler.dart';
import '../../../../app_route/app_pages.dart';
import '../../../../utils/rs_l_t_s_am.dart';

class QuestionController extends GetxController {
  final QuestionRepo repo = QuestionRepo();

  RxBool isLoading = false.obs;
  RxList<String> subjectList = <String>[].obs;
  RxList<SubjectQuestionModel> subjects = <SubjectQuestionModel>[].obs;
  RxString selectedLanguage = "English".obs;

  late StopWatchTimer examTimer;
  late StopWatchTimer questionTimer;

  final RxInt selectedSubjectIndex = 0.obs;
  final RxInt currentQuestionIndex = 0.obs;
  final RxInt globalQuestionNumber = 1.obs;

  final RxMap<int, List<RxInt>> subjectAnswers = <int, List<RxInt>>{}.obs;
  final RxMap<int, int> subjectCurrentQuestion = <int, int>{}.obs;

  final List<QuestionModel> allQuestions = [];
  final List<RxInt> allAnswers = [];

  bool isSubmitting = false;
  final Set<int> submittedSections = {};

  int testId = 0;
  int subCategoryId = 0;
  int totalExamDurationInMs = 0;

  void initQuiz({
    required int tId,
    required int subCatId,
    required String duration,
  }) {
    testId = tId;
    subCategoryId = subCatId;

    int mins = int.tryParse(duration) ?? 30;
    totalExamDurationInMs = StopWatchTimer.getMilliSecFromMinute(mins);

    examTimer = StopWatchTimer(
      mode: StopWatchMode.countDown,
      presetMillisecond: totalExamDurationInMs,
      onEnded: () {
        autoSubmitFromTimer();
      },
    );

    questionTimer = StopWatchTimer(mode: StopWatchMode.countUp);

    loadQuestions();

    examTimer.onStartTimer();
    questionTimer.onStartTimer();
  }

  @override
  void onClose() {
    examTimer.dispose();
    questionTimer.dispose();
    super.onClose();
  }

  Future<void> loadQuestions() async {
    final token = await prefHandler.getLoginToken();

    await _getQuestions(
      requestData: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token ?? "",
          "PR_SUB_CATEGORY": subCategoryId,
          "PR_TEST": testId,
        },
      },
    );

    subjectAnswers.clear();
    allQuestions.clear();
    allAnswers.clear();

    for (int i = 0; i < subjects.length; i++) {
      subjectAnswers[i] = List.generate(
        subjects[i].questions.length,
            (_) => (-1).obs,
      );

      allQuestions.addAll(subjects[i].questions);
      allAnswers.addAll(
        List.generate(subjects[i].questions.length, (_) => (-1).obs),
      );
    }
  }

  Future<void> _getQuestions({
    required Map<String, dynamic> requestData,
  }) async {
    try {
      isLoading.value = true;
      subjectList.clear();
      subjects.clear();

      final data = await repo.getQuestions(requestData: requestData);

      subjectList.assignAll(data.map((e) => e.subjectTitle ?? ""));
      subjects.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void resetQuestionTimer() {
    questionTimer.onStopTimer();
    questionTimer.onResetTimer();
    questionTimer.onStartTimer();
  }

  // void selectSubject(int index, {required VoidCallback onSectionNotSubmitted}) {
  //   if (submittedSections.contains(index)) {
  //     Get.snackbar(
  //       "Section Locked 🔒",
  //       "you cannot go back to an already submitted section.",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.orange.shade600,
  //       colorText: Colors.white,
  //       margin: const EdgeInsets.all(12),
  //       borderRadius: 12,
  //     );
  //     return;
  //   }
  //
  //   if (index > selectedSubjectIndex.value &&
  //       !submittedSections.contains(selectedSubjectIndex.value)) {
  //     onSectionNotSubmitted();
  //     return;
  //   }
  //
  //   selectedSubjectIndex.value = index;
  //   currentQuestionIndex.value = subjectCurrentQuestion[index] ?? 0;
  //
  //   int questionNo = 1;
  //   for (int i = 0; i < index; i++) {
  //     questionNo += subjects[i].questions.length;
  //   }
  //   globalQuestionNumber.value = questionNo;
  // }

  void selectSubject(int index, {required VoidCallback onSectionNotSubmitted}) {
    // RULE 1: Agar Target Section submit ho chuka hai -> Locked
    if (submittedSections.contains(index)) {
      Get.snackbar(
        "Section Locked 🔒",
        "You cannot go back to an already submitted section.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade800,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
      );
      return;
    }

    // RULE 2: Agar Current Section me ek bhi question attempt hua hai aur wo submit nahi hua -> Action Not Allowed
    bool currentHasAttempt = subjectAnswers[selectedSubjectIndex.value]!.any((ans) => ans.value != -1);
    if (index != selectedSubjectIndex.value && currentHasAttempt && !submittedSections.contains(selectedSubjectIndex.value)) {
      onSectionNotSubmitted(); // Ye screen par dialog open karega ("Please submit current section")
      return;
    }

    // Dono pass hue matlab user freely jump kar sakta hai
    selectedSubjectIndex.value = index;
    currentQuestionIndex.value = subjectCurrentQuestion[index] ?? 0;

    int questionNo = 1;
    for (int i = 0; i < index; i++) {
      questionNo += subjects[i].questions.length;
    }
    globalQuestionNumber.value = questionNo;

    resetQuestionTimer();
  }

  void goToPreviousSubject({required VoidCallback onSectionNotSubmitted}) {
    if (selectedSubjectIndex.value > 0) {
      selectSubject(
        selectedSubjectIndex.value - 1,
        onSectionNotSubmitted: onSectionNotSubmitted,
      );
    }
  }

  void goToNextSubject({required VoidCallback onSectionNotSubmitted}) {
    if (selectedSubjectIndex.value < subjectList.length - 1) {
      selectSubject(
        selectedSubjectIndex.value + 1,
        onSectionNotSubmitted: onSectionNotSubmitted,
      );
    }
  }

  // void goToQuestion(int globalIndex) {
  //   int runningIndex = 0;
  //   for (int subject = 0; subject < subjects.length; subject++) {
  //     final questions = subjects[subject].questions;
  //     if (globalIndex < runningIndex + questions.length) {
  //
  //       if (submittedSections.contains(subject)) {
  //         Get.snackbar(
  //           "Section Locked 🔒",
  //           "This section has already been submitted.",
  //           snackPosition: SnackPosition.BOTTOM,
  //           backgroundColor: Colors.orange.shade800,
  //           colorText: Colors.white,
  //           margin: const EdgeInsets.all(12),
  //           borderRadius: 12,
  //         );
  //         return;
  //       }
  //
  //       // --- DSSSB STRICT RULE 3: Block jumping to future sections without submitting current ---
  //       if (subject > selectedSubjectIndex.value && !submittedSections.contains(selectedSubjectIndex.value)) {
  //         Get.snackbar(
  //           "Action Not Allowed",
  //           "Please submit the current section first.",
  //           snackPosition: SnackPosition.BOTTOM,
  //           backgroundColor: Colors.orange.shade800,
  //           colorText: Colors.white,
  //           margin: const EdgeInsets.all(12),
  //           borderRadius: 12,
  //         );
  //         return;
  //       }
  //
  //       selectedSubjectIndex.value = subject;
  //       currentQuestionIndex.value = globalIndex - runningIndex;
  //       subjectCurrentQuestion[selectedSubjectIndex.value] =
  //           currentQuestionIndex.value;
  //       globalQuestionNumber.value = globalIndex + 1;
  //       resetQuestionTimer();
  //
  //       currentQuestionIndex.refresh();
  //       selectedSubjectIndex.refresh();
  //
  //       Get.back(); // Palette close hoga
  //       return;
  //     }
  //     runningIndex += questions.length;
  //   }
  // }

  void goToQuestion(int globalIndex) {
    int runningIndex = 0;
    for (int subject = 0; subject < subjects.length; subject++) {
      final questions = subjects[subject].questions;
      if (globalIndex < runningIndex + questions.length) {

        // Agar same section ke hi kisi question par click kiya hai, toh directly jump karo
        if (subject == selectedSubjectIndex.value) {
          currentQuestionIndex.value = globalIndex - runningIndex;
          subjectCurrentQuestion[selectedSubjectIndex.value] = currentQuestionIndex.value;
          globalQuestionNumber.value = globalIndex + 1;
          resetQuestionTimer();

          currentQuestionIndex.refresh();
          selectedSubjectIndex.refresh();
          Get.back();
          return;
        }

        // RULE 1: Palette se submitted section me jump karne ki koshish -> Locked
        if (submittedSections.contains(subject)) {
          Get.snackbar(
            "Section Locked 🔒",
            "This section has already been submitted.",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.orange.shade800,
            colorText: Colors.white,
            margin: const EdgeInsets.all(12),
            borderRadius: 12,
          );
          return;
        }

        // RULE 2: Agar current section start ho chuka hai (attempt > 0) -> Dialog dikhao aur roko
        bool currentHasAttempt = subjectAnswers[selectedSubjectIndex.value]!.any((ans) => ans.value != -1);
        if (currentHasAttempt && !submittedSections.contains(selectedSubjectIndex.value)) {
          Get.snackbar(
            "Action Not Allowed",
            "Please submit the current section first before jumping to another section.",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.orange.shade800,
            colorText: Colors.white,
            margin: const EdgeInsets.all(12),
            borderRadius: 12,
          );
          return;
        }

        selectedSubjectIndex.value = subject;
        currentQuestionIndex.value = globalIndex - runningIndex;
        subjectCurrentQuestion[selectedSubjectIndex.value] = currentQuestionIndex.value;
        globalQuestionNumber.value = globalIndex + 1;
        resetQuestionTimer();

        currentQuestionIndex.refresh();
        selectedSubjectIndex.refresh();

        Get.back();
        return;
      }
      runningIndex += questions.length;
    }
  }

  // void goToPreviousQuestion() {
  //   if (currentQuestionIndex.value > 0) {
  //     currentQuestionIndex.value--;
  //     subjectCurrentQuestion[selectedSubjectIndex.value] =
  //         currentQuestionIndex.value;
  //     if (globalQuestionNumber.value > 1) globalQuestionNumber.value--;
  //     resetQuestionTimer();
  //     return;
  //   }
  //
  //   // --- DSSSB STRICT RULE 4: Cannot jump back to the previous section via Previous button ---
  //   if (selectedSubjectIndex.value > 0) {
  //     Get.snackbar(
  //       "Section Locked 🔒",
  //       "You cannot go back to the previous section in DSSSB pattern.",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.orange.shade800,
  //       colorText: Colors.white,
  //       margin: const EdgeInsets.all(12),
  //       borderRadius: 12,
  //     );
  //   }
  // }

  void goToPreviousQuestion() {
    if (currentQuestionIndex.value > 0) {
      currentQuestionIndex.value--;
      subjectCurrentQuestion[selectedSubjectIndex.value] = currentQuestionIndex.value;
      if (globalQuestionNumber.value > 1) globalQuestionNumber.value--;
      resetQuestionTimer();
      return;
    }

    if (selectedSubjectIndex.value > 0) {
      int targetSubject = selectedSubjectIndex.value - 1;

      if (submittedSections.contains(targetSubject)) {
        Get.snackbar(
          "Section Locked 🔒",
          "You cannot go back to an already submitted section.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade800,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          borderRadius: 12,
        );
        return;
      }

      // RULE 2: Current section me attempt start ho chuka hai -> Action Not Allowed
      bool currentHasAttempt = subjectAnswers[selectedSubjectIndex.value]!.any((ans) => ans.value != -1);
      if (currentHasAttempt && !submittedSections.contains(selectedSubjectIndex.value)) {
        Get.snackbar(
          "Action Not Allowed",
          "Please submit the current section first.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade800,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          borderRadius: 12,
        );
        return;
      }

      selectedSubjectIndex.value = targetSubject;
      currentQuestionIndex.value = subjects[selectedSubjectIndex.value].questions.length - 1;
      globalQuestionNumber.value--;
      subjectCurrentQuestion[selectedSubjectIndex.value] = currentQuestionIndex.value;
      resetQuestionTimer();
    }
  }

  void goToNextQuestion({
    bool autoMove = false,
    required VoidCallback onShowFinalSubmitDialog,
    required VoidCallback onShowSubmitSectionDialog,
  }) {
    if (currentQuestionIndex.value <
        subjects[selectedSubjectIndex.value].questions.length - 1) {
      currentQuestionIndex.value++;
      subjectCurrentQuestion[selectedSubjectIndex.value] =
          currentQuestionIndex.value;
      globalQuestionNumber.value++;
      resetQuestionTimer();
    } else {
      final isLastSubject = selectedSubjectIndex.value == subjects.length - 1;
      if (!isLastSubject) {
        handleBottomButton(
          onShowSubmitSectionDialog: onShowSubmitSectionDialog,
          onShowFinalSubmitDialog: onShowFinalSubmitDialog,
        );
      } else {
        if (autoMove) {
          onShowFinalSubmitDialog();
        } else {
          Get.snackbar(
            "Completed",
            "You have reached the last question",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: const Color(0xFF009688),
            colorText: Colors.white,
            margin: const EdgeInsets.all(12),
            borderRadius: 12,
            duration: const Duration(seconds: 2),
          );
        }
      }
    }
  }

  // void handleBottomButton({
  //   required VoidCallback onShowSubmitSectionDialog,
  //   required VoidCallback onShowFinalSubmitDialog,
  // })
  // {
  //   final isLastQuestion =
  //       currentQuestionIndex.value ==
  //           subjects[selectedSubjectIndex.value].questions.length - 1;
  //   final isLastSubject = selectedSubjectIndex.value == subjects.length - 1;
  //
  //   if (!isLastQuestion) {
  //     goToNextQuestion(
  //       onShowFinalSubmitDialog: onShowFinalSubmitDialog,
  //       onShowSubmitSectionDialog: onShowSubmitSectionDialog,
  //     );
  //     return;
  //   }
  //
  //   if (!isLastSubject) {
  //     onShowSubmitSectionDialog();
  //     return;
  //   }
  //
  //   onShowFinalSubmitDialog();
  // }


  void handleBottomButton({
    required VoidCallback onShowSubmitSectionDialog,
    required VoidCallback onShowFinalSubmitDialog,
  }) {
    final isLastQuestion = currentQuestionIndex.value == subjects[selectedSubjectIndex.value].questions.length - 1;

    if (!isLastQuestion) {
      goToNextQuestion(
        onShowFinalSubmitDialog: onShowFinalSubmitDialog,
        onShowSubmitSectionDialog: onShowSubmitSectionDialog,
      );
      return;
    }

    // 👇 NAYA LOGIC: Check karo kitne section submit hone baaki hain
    int pendingCount = subjects.length - submittedSections.length;

    if (pendingCount <= 1) {
      onShowFinalSubmitDialog(); // Agar 1 hi bacha hai, toh Final Submit dikhao
    } else {
      onShowSubmitSectionDialog(); // Warna Submit Section dikhao
    }
  }

  Future<void> updateAndSaveAnswer(
      QuestionModel question,
      int selectedOption,
      int qIndex,
      int globalIndex,
      ) async {
    subjectAnswers[selectedSubjectIndex.value]![qIndex].value = selectedOption;
    allAnswers[globalIndex + qIndex].value = selectedOption;

    final token = await prefHandler.getLoginToken();
    await _saveAnswerCall(
      token: token ?? "",
      testId: testId,
      question: question,
      selectedOption: selectedOption,
      timeTaken: questionTimer.rawTime.value ~/ 1000,
      isFinalSubmit: false,
    );
  }

  Future<bool> _saveAnswerCall({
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

  // void autoSubmitFromTimer() {
  //   if (isSubmitting) return;
  //   RSLTSAM.showSnack(
  //     title: "Time Over",
  //     message: "Your test has been submitted automatically.",
  //   );
  //   Future.delayed(const Duration(milliseconds: 300), () {
  //     submitQuiz();
  //   });
  // }

  void autoSubmitFromTimer() {
    if (isSubmitting) return;
    if (Get.isDialogOpen == true || Get.isBottomSheetOpen == true) {
      Get.back();
    }

    RSLTSAM.showSnack(
      title: "Time Over",
      message: "Your test has been submitted automatically.",
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      submitQuiz();
    });
  }

  // Future<void> submitQuiz() async {
  //   if (isSubmitting) return;
  //   isSubmitting = true;
  //
  //   final token = await prefHandler.getLoginToken();
  //   QuestionModel? finalQuestion;
  //   int finalAnswer = -1;
  //
  //   outer:
  //   for (int subjectIndex = 0; subjectIndex < subjects.length; subjectIndex++) {
  //     final questions = subjects[subjectIndex].questions;
  //     final answers = subjectAnswers[subjectIndex]!;
  //     for (int i = 0; i < questions.length; i++) {
  //       if (answers[i].value != -1) {
  //         finalQuestion = questions[i];
  //         finalAnswer = answers[i].value;
  //         break outer;
  //       }
  //     }
  //   }
  //
  //   if (finalQuestion == null) {
  //     isSubmitting = false;
  //     Get.snackbar("Alert", "Please answer at least one question.");
  //     return;
  //   }
  //
  //   int remainingTimeInMs = examTimer.rawTime.value;
  //   int totalTimeTakenInMs = totalExamDurationInMs - remainingTimeInMs;
  //   int totalTimeTakenInSeconds = totalTimeTakenInMs ~/ 1000;
  //
  //   await _saveAnswerCall(
  //     token: token ?? "",
  //     testId: testId,
  //     question: finalQuestion,
  //     selectedOption: finalAnswer,
  //     timeTaken: totalTimeTakenInSeconds,
  //     isFinalSubmit: true,
  //   );
  //
  //   examTimer.onStopTimer();
  //   questionTimer.onStopTimer();
  //
  //   Get.offNamed(Routes.RESULT_VIEW, arguments: {"testId": testId, "token": token});
  //   isSubmitting = false;
  // }

  Future<void> submitQuiz() async {
    if (isSubmitting) return;
    isSubmitting = true;

    if (Get.isDialogOpen == true || Get.isBottomSheetOpen == true) {
      Get.back();
    }

    final token = await prefHandler.getLoginToken();
    QuestionModel? finalQuestion;
    int finalAnswer = -1;

    outer:
    for (int subjectIndex = 0; subjectIndex < subjects.length; subjectIndex++) {
      final questions = subjects[subjectIndex].questions;
      final answers = subjectAnswers[subjectIndex]!;
      for (int i = 0; i < questions.length; i++) {
        if (answers[i].value != -1) {
          finalQuestion = questions[i];
          finalAnswer = answers[i].value;
          break outer;
        }
      }
    }

    int remainingTimeInMs = examTimer.rawTime.value;
    int totalTimeTakenInMs = totalExamDurationInMs - remainingTimeInMs;
    int totalTimeTakenInSeconds = totalTimeTakenInMs ~/ 1000;

    if (finalQuestion != null) {

      await _saveAnswerCall(
        token: token ?? "",
        testId: testId,
        question: finalQuestion,
        selectedOption: finalAnswer,
        timeTaken: totalTimeTakenInSeconds,
        isFinalSubmit: true,
      );
    } else {

      if (subjects.isNotEmpty && subjects[0].questions.isNotEmpty) {
        await _saveAnswerCall(
          token: token ?? "",
          testId: testId,
          question: subjects[0].questions[0],
          selectedOption: -1,
          timeTaken: totalTimeTakenInSeconds,
          isFinalSubmit: true,
        );
      }
    }

    examTimer.onStopTimer();
    questionTimer.onStopTimer();

    Get.offNamed(Routes.RESULT_VIEW, arguments: {"testId": testId, "token": token});
    isSubmitting = false;
  }

  int get attemptedCount {
    int total = 0;
    subjectAnswers.forEach((_, answers) {
      total += answers.where((e) => e.value != -1).length;
    });
    return total;
  }

  int get skippedCount {
    int totalQuestions = 0;
    for (final subject in subjects) {
      totalQuestions += subject.questions.length;
    }
    return totalQuestions - attemptedCount;
  }

  int get totalQuestions =>
      subjects.fold(0, (sum, subject) => sum + subject.questions.length);
}