import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:rank_crackers/Screen/Dashboard/common_page/mcq_view_page/question_palette_controller.dart';
import 'package:rank_crackers/db/cache/preference_handler.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import '../../../../../../../constants/rs_c.dart';
import '../../../../../../../widget/rs_t_i_b.dart';
import '../../../../../../../widget/styles/rs_style.dart';
import '../../../../app_route/app_pages.dart';
import '../../../../utils/rs_l_t_s_am.dart';
import 'question_palette_model.dart';

class QuizViewPage extends StatefulWidget {
  final String examTitle;
  final String subExamTitle;

  final String testTitle;

  //final int totalQuestions;
  final int testId;
  final int subCategoryId;
  final String language;
  final String examDuration;

  QuizViewPage({
    super.key,
    required this.examTitle,
    required this.subExamTitle,
    required this.subCategoryId,
    required this.testTitle,
    //required this.totalQuestions,
    required this.testId,
    required this.language,
    required this.examDuration
  });

  @override
  State<QuizViewPage> createState() => _QuizViewPageState();
}

class _QuizViewPageState extends State<QuizViewPage> {
  final QuestionController controller = Get.find<QuestionController>();

  //final QuestionController controller = Get.put(QuestionController());

  late StopWatchTimer examTimer;
  late StopWatchTimer questionTimer;

  final ScrollController _subjectScrollController = ScrollController();

  final RxInt selectedSubjectIndex = 0.obs;
  final RxInt currentQuestionIndex = 0.obs;
  final RxInt globalQuestionNumber = 1.obs;
  Map<int, List<RxInt>> subjectAnswers = {};
  Map<int, int> subjectCurrentQuestion = {};

  final List<QuestionModel> allQuestions = [];

  final List<RxInt> allAnswers = [];

  bool _isSubmitting = false;
  final Set<int> submittedSections = {};

  @override
  void initState() {
    super.initState();

    // examTimer = StopWatchTimer(
    //   mode: StopWatchMode.countDown,
    //   presetMillisecond: StopWatchTimer.getMilliSecFromMinute(30),
    examTimer = StopWatchTimer(
        mode: StopWatchMode.countDown,
        presetMillisecond: StopWatchTimer.getMilliSecFromMinute(
          int.tryParse(widget.examDuration) ?? 30,
        ),
      onEnded: () {
        print("EXAM TIMER END");
        _autoSubmitFromTimer();
      },
    );

    // questionTimer = StopWatchTimer(
    //   mode: StopWatchMode.countDown,
    //   presetMillisecond:
    //   StopWatchTimer.getMilliSecFromSecond(60),
    //   onEnded: () {
    //     print("QUESTION TIMER END");
    //     _goToNextQuestion(autoMove: true);
    //   },
    // );

    questionTimer = StopWatchTimer(mode: StopWatchMode.countUp);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadQuestions();

      examTimer.onStartTimer();
      questionTimer.onStartTimer();
    });
  }

  Future<void> loadQuestions() async {
    final token = await prefHandler.getLoginToken();

    await controller.getQuestions(
      requestData: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token ?? "",
          "PR_SUB_CATEGORY": widget.subCategoryId,
          "PR_TEST": widget.testId,
        },
      },
    );

    // if (controller.subjects.isNotEmpty &&
    //     controller.subjects.first.questions.isNotEmpty) {
    //
    //   selectedAnswers = List.generate(
    //     controller.subjects.first.questions.length,
    //         (_) => (-1).obs,
    //   );
    // } else {
    //   selectedAnswers = [];
    // }

    subjectAnswers.clear();

    allQuestions.clear();
    allAnswers.clear();

    for (int i = 0; i < controller.subjects.length; i++) {
      subjectAnswers[i] = List.generate(
        controller.subjects[i].questions.length,
        (_) => (-1).obs,
      );

      allQuestions.addAll(controller.subjects[i].questions);

      allAnswers.addAll(
        List.generate(controller.subjects[i].questions.length, (_) => (-1).obs),
      );
    }

    setState(() {});
  }

  @override
  void dispose() {
    examTimer.dispose();
    questionTimer.dispose();
    _subjectScrollController.dispose();
    super.dispose();
  }

  void _resetQuestionTimer() {
    questionTimer.onStopTimer();
    questionTimer.onResetTimer();
    questionTimer.onStartTimer();
  }

  void _selectSubject(int index) {

    if (index > selectedSubjectIndex.value &&
        !submittedSections.contains(selectedSubjectIndex.value)) {

      AppDialog.show(

        title: "Section Not Submitted",

        message:
        "Please submit the current section before moving to the next section.",

        icon: Icons.warning_amber_rounded,

        iconColor: Colors.orange,

        positiveText: "OK",

      );

      return; // Stop here
    }

    selectedSubjectIndex.value = index;
    currentQuestionIndex.value = subjectCurrentQuestion[index] ?? 0;

    int questionNo = 1;

    for (int i = 0; i < index; i++) {
      questionNo += controller.subjects[i].questions.length;
    }

    globalQuestionNumber.value = questionNo;

  }

  void _goToPreviousSubject() {
    if (selectedSubjectIndex.value > 0) {
      _selectSubject(selectedSubjectIndex.value - 1);
    }
  }

  void _goToNextSubject() {
    if (selectedSubjectIndex.value < controller.subjectList.length - 1) {
      _selectSubject(selectedSubjectIndex.value + 1);
    }
  }

  void _goToQuestion(int globalIndex) {
    int runningIndex = 0;

    for (int subject = 0; subject < controller.subjects.length; subject++) {
      final questions = controller.subjects[subject].questions;

      if (globalIndex < runningIndex + questions.length) {
        selectedSubjectIndex.value = subject;

        currentQuestionIndex.value = globalIndex - runningIndex;

        subjectCurrentQuestion[selectedSubjectIndex.value] =
            currentQuestionIndex.value;

        globalQuestionNumber.value = globalIndex + 1;

        _resetQuestionTimer();

        if (Get.isOverlaysOpen) {
          Get.back();
        }

        return;
      }

      runningIndex += questions.length;
    }
  }

  void _goToPreviousQuestion() {
    // Previous question in same subject
    if (currentQuestionIndex.value > 0) {
      currentQuestionIndex.value--;

      subjectCurrentQuestion[selectedSubjectIndex.value] =
          currentQuestionIndex.value;
      if (globalQuestionNumber.value > 1) {
        globalQuestionNumber.value--;
      }

      _resetQuestionTimer();
      return;
    }

    // Previous subject
    if (selectedSubjectIndex.value > 0) {
      selectedSubjectIndex.value--;

      currentQuestionIndex.value =
          controller.subjects[selectedSubjectIndex.value].questions.length - 1;

      globalQuestionNumber.value--;

      _resetQuestionTimer();
    }
  }

  void _goToNextQuestion({bool autoMove = false}) {
    if (currentQuestionIndex.value <
        controller.subjects[selectedSubjectIndex.value].questions.length - 1) {
      currentQuestionIndex.value++;

      subjectCurrentQuestion[selectedSubjectIndex.value] =
          currentQuestionIndex.value;
      globalQuestionNumber.value++;
      _resetQuestionTimer();
    } else {
      final isLastSubject =
          selectedSubjectIndex.value == controller.subjects.length - 1;

      if (!isLastSubject) {
        _handleBottomButton();
      } else {
        if (autoMove) {
          _showSubmitConfirmationDialog();
        } else {
          Get.snackbar(
            "Completed",
            "You have reached the last question",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: RSColor.cbtTeal,
            colorText: Colors.white,
            margin: const EdgeInsets.all(12),
            borderRadius: 12,
            duration: const Duration(seconds: 2),
          );
        }
      }
    }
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

    for (final subject in controller.subjects) {
      totalQuestions += subject.questions.length;
    }

    return totalQuestions - attemptedCount;
  }


  int get correctCount {
    int count = 0;

    for (
      int subjectIndex = 0;
      subjectIndex < controller.subjects.length;
      subjectIndex++
    ) {
      final questions = controller.subjects[subjectIndex].questions;
      final answers = subjectAnswers[subjectIndex]!;

      for (int i = 0; i < questions.length; i++) {
        if (answers[i].value == -1) continue;

        final correct = int.tryParse(questions[i].answer ?? "0") ?? 0;

        if ((answers[i].value + 1) == correct) {
          count++;
        }
      }
    }

    return count;
  }


  int get wrongCount {
    int count = 0;

    for (
      int subjectIndex = 0;
      subjectIndex < controller.subjects.length;
      subjectIndex++
    ) {
      final questions = controller.subjects[subjectIndex].questions;
      final answers = subjectAnswers[subjectIndex]!;

      for (int i = 0; i < questions.length; i++) {
        if (answers[i].value == -1) continue;

        final correct = int.tryParse(questions[i].answer ?? "0") ?? 0;

        if ((answers[i].value + 1) != correct) {
          count++;
        }
      }
    }

    return count;
  }

  int get scorePercentage {
    // if (questions.isEmpty) return 0;

    if (controller.subjects.isEmpty) return 0;
    return ((correctCount /
                controller
                    .subjects[selectedSubjectIndex.value]
                    .questions
                    .length) *
            100)
        .round();
  }

  int get totalQuestions {
    return controller.subjects.fold(
      0,
      (sum, subject) => sum + subject.questions.length,
    );
  }

  void _showSubmitConfirmationDialog() {
    if (_isSubmitting) return;

    Get.dialog(
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 62,
                width: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: RSColor.cbtTeal.withOpacity(0.12),
                ),
                child: Icon(
                  Icons.assignment_turned_in_rounded,
                  color: RSColor.cbtTeal,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
              RSText(
                "Submit Test?",
                style: TStyle.f18_B.styleWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff1B1B1B),
                ),
              ),
              const SizedBox(height: 10),
              RSText(
                "Are you sure you want to submit your test?\nYou can still review your answers before final submission.",
                textAlign: TextAlign.center,
                style: TStyle.f14_M.styleWith(color: const Color(0xff666666)),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xffF6F8F8),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    _dialogInfoRow("Total Questions", "$totalQuestions"),
                    const SizedBox(height: 8),
                    _dialogInfoRow("Attempted", "$attemptedCount"),
                    const SizedBox(height: 8),
                    _dialogInfoRow("Skipped", "$skippedCount"),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => Get.back(),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: RSText(
                            "Review",
                            style: TStyle.f14_B.styleWith(
                              color: const Color(0xff1B1B1B),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Get.back();
                        _submitQuiz();
                      },
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: RSColor.cbtTeal,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: RSText(
                            "Submit",
                            style: TStyle.f14_B.styleWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  Widget _dialogInfoRow(String title, String value) {
    return Row(
      children: [
        Expanded(
          child: RSText(
            title,
            style: TStyle.f14_M.styleWith(color: const Color(0xff444444)),
          ),
        ),
        RSText(
          value,
          style: TStyle.f14_B.styleWith(
            color: RSColor.cbtTeal,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  void _autoSubmitFromTimer() {
    if (_isSubmitting) return;

    RSLTSAM.showSnack(
      title: "Time Over",
     message:  "Your test has been submitted automatically.",
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      _submitQuiz();
    });
  }


  Future<void> _submitQuiz() async {
    if (_isSubmitting) return;
    _isSubmitting = true;

    final token = await prefHandler.getLoginToken();

    QuestionModel? finalQuestion;
    int finalAnswer = -1;

    outer:
    for (
      int subjectIndex = 0;
      subjectIndex < controller.subjects.length;
      subjectIndex++
    ) {
      final questions = controller.subjects[subjectIndex].questions;
      final answers = subjectAnswers[subjectIndex]!;

      for (int i = 0; i < questions.length; i++) {
        if (answers[i].value != -1) {
          finalQuestion = questions[i];
          finalAnswer = answers[i].value;
          break outer;
        }
      }
    }

    if (finalQuestion == null) {
      _isSubmitting = false;
      Get.snackbar("Alert", "Please answer at least one question.");
      return;
    }

    await controller.saveAnswer(
      token: token ?? "",
      testId: widget.testId,
      question: finalQuestion,
      selectedOption: finalAnswer,
      timeTaken: questionTimer.rawTime.value ~/ 1000,
      isFinalSubmit: true,
    );

    examTimer.onStopTimer();
    questionTimer.onStopTimer();

    Get.offNamed(
      Routes.RESULT_VIEW,
      arguments: {"testId": widget.testId, "token": token},
    );

    _isSubmitting = false;
  }

  void _handleBottomButton() {
    final isLastQuestion =
        currentQuestionIndex.value ==
        controller.subjects[selectedSubjectIndex.value].questions.length - 1;

    final isLastSubject =
        selectedSubjectIndex.value == controller.subjects.length - 1;

    // Normal Question
    if (!isLastQuestion) {
      _goToNextQuestion();
      return;
    }

    // Last Question of Current Section
    if (!isLastSubject) {
      AppDialog.show(

        title: "Submit Section",

        message:
        "Are you sure you want to submit ${controller.subjects[selectedSubjectIndex.value].subjectTitle} section?\n\n"
            "After submission you cannot modify the answers of this section.",

        icon: Icons.assignment_turned_in_rounded,

        iconColor: Colors.orange,

        positiveText: "Submit Section",

        negativeText: "Cancel",

        onPositive: () {

          submittedSections.add(
            selectedSubjectIndex.value,
          );

          _selectSubject(
            selectedSubjectIndex.value + 1,
          );

        },

      );

      return;
    }

    // Last Question of Last Section
    _showSubmitConfirmationDialog();
  }

  void _openQuestionPalette() {
    if (controller.subjects.isEmpty) return;

    if (selectedSubjectIndex.value >= controller.subjects.length) {
      selectedSubjectIndex.value = 0;
    }

    final questions = controller.subjects[selectedSubjectIndex.value].questions;

    Get.to(
      () => QuestionPalettePage(
        questionsCount: allQuestions.length,
        currentQuestionIndex: currentQuestionIndex,
        globalQuestionNumber: globalQuestionNumber,
        selectedAnswers: allAnswers,
        onQuestionTap: _goToQuestion,
        onSubmitTap: _showSubmitConfirmationDialog,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // print("API QUESTION LENGTH => ${controller.subjects[selectedSubjectIndex.value].questions.length}");
    if (controller.subjects.isNotEmpty &&
        selectedSubjectIndex.value < controller.subjects.length) {
      print(
        "API QUESTION LENGTH => ${controller.subjects[selectedSubjectIndex.value].questions.length}",
      );
    }
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isWeb = screenWidth >= 900;
    final bool isSmall = screenWidth < 600;

    return WillPopScope(
      onWillPop: () async {
        _showSubmitConfirmationDialog();
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xffF6F8F8),
        appBar: AppBar(
          backgroundColor: RSColor.cbtTeal,
          elevation: 0,
          scrolledUnderElevation: 0,
          leadingWidth: isSmall ? 130 : 180,
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Icon(Icons.alarm, color: Colors.white),
                const SizedBox(width: 6),
                Expanded(
                  child: StreamBuilder<int>(
                    stream: examTimer.rawTime,
                    initialData: examTimer.rawTime.value,
                    builder: (context, snapshot) {
                      final value = snapshot.data ?? 0;
                      final displayTime = StopWatchTimer.getDisplayTime(
                        value,
                        hours: true,
                        minute: true,
                        second: true,
                        milliSecond: false,
                      );

                      return FittedBox(
                        alignment: Alignment.centerLeft,
                        fit: BoxFit.scaleDown,
                        child: RSText(
                          displayTime,
                          style: TStyle.f14_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [
            InkWell(
              onTap: _showInstructionDialog,
              borderRadius: BorderRadius.circular(30),
              child: const Padding(
                padding: EdgeInsets.all(10.0),
                child: Icon(Icons.info_outline, color: Colors.white),
              ),
            ),
            const SizedBox(width: 4),
          ],
        ),
        body: Column(
          children: [
            Container(
              color: Colors.white,
              height: 50,
              child: Obx(
                () => Row(
                  children: [
                    SizedBox(
                      width: 40,
                      child: IconButton(
                        onPressed: _goToPreviousSubject,
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        icon: Icon(
                          Icons.chevron_left,
                          size: 24,
                          color: selectedSubjectIndex.value == 0
                              ? Colors.grey
                              : RSColor.cbtTeal,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: _subjectScrollController,
                        scrollDirection: Axis.horizontal,

                        // itemCount: subjects.length,
                        itemCount: controller.subjectList.length,

                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () => _selectSubject(index),
                            child: _buildSubjectItem(
                              controller.subjectList[index],
                              index == selectedSubjectIndex.value,
                              isWeb,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: IconButton(
                        onPressed: _goToNextSubject,
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        icon: Icon(
                          Icons.chevron_right,
                          size: 24,
                          color:
                              selectedSubjectIndex.value ==
                                  controller.subjectList.length - 1
                              ? Colors.grey
                              : RSColor.cbtTeal,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),

            Container(
              color: Colors.white,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              constraints: const BoxConstraints(minHeight: 50),
              child: isSmall
                  ? SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        height: 50,
                        child: Row(
                          children: [
                            SizedBox(
                              width: 55,
                              child: Center(
                                child: Obx(
                                  () => RSText(
                                    "Q-${currentQuestionIndex.value + 1}",
                                    style: TStyle.f16_B.styleWith(
                                      color: const Color(0xff1B1B1B),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 55),
                            Container(
                              height: 30,
                              width: 35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: RSColor.cbtGreenAccent.withOpacity(0.18),
                              ),
                              child: Center(
                                child: RSText(
                                  "+1",
                                  style: TStyle.f12_B.styleWith(
                                    color: const Color(0xff1B1B1B),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Container(
                              height: 25,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: Colors.redAccent.withOpacity(0.16),
                              ),
                              child: Center(
                                child: RSText(
                                  "-0.25",
                                  style: TStyle.f12_B.styleWith(
                                    color: const Color(0xff1B1B1B),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              height: 30,
                              width: 85,
                              child: Row(
                                children: [
                                  Icon(Icons.alarm, color: RSColor.cbtTeal),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: StreamBuilder<int>(
                                      stream: questionTimer.rawTime,
                                      initialData: questionTimer.rawTime.value,
                                      builder: (context, snapshot) {
                                        final value = snapshot.data ?? 0;
                                        final displayTime =
                                            StopWatchTimer.getDisplayTime(
                                              value,
                                              hours: false,
                                              minute: true,
                                              second: true,
                                              milliSecond: false,
                                            );

                                        return RSText(
                                          displayTime,
                                          style: TStyle.f14_B.styleWith(
                                            color: const Color(0xff1B1B1B),
                                            fontWeight: FontWeight.bold,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 5),
                            InkWell(
                              onTap: _openQuestionPalette,
                              borderRadius: BorderRadius.circular(4),
                              child: Container(
                                height: 33,
                                width: 27,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: RSColor.cbtTeal),
                                ),
                                child: Icon(
                                  Icons.remove_red_eye_outlined,
                                  color: RSColor.cbtTeal,
                                  size: 18,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),

                            // const Icon(Icons.more_vert, color: Colors.black),
                            Obx(
                              () => PopupMenuButton<String>(
                                tooltip: "Change Language",

                                onSelected: (value) {
                                  controller.selectedLanguage.value = value;
                                },

                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: "English",
                                    child: Row(
                                      children: [
                                        Text(
                                          "A",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text("English"),
                                      ],
                                    ),
                                  ),

                                  const PopupMenuItem(
                                    value: "Hindi",
                                    child: Row(
                                      children: [
                                        Text(
                                          "अ",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text("Hindi"),
                                      ],
                                    ),
                                  ),
                                ],

                                child: Container(
                                  height: 33,
                                  width: 27,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: RSColor.cbtTeal),
                                    borderRadius: BorderRadius.circular(4),
                                  ),

                                  child: Center(
                                    child: Text(
                                      controller.selectedLanguage.value ==
                                              "Hindi"
                                          ? "अ"
                                          : "A",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: RSColor.cbtTeal,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Row(
                      children: [
                        SizedBox(
                          width: 55,
                          child: Center(
                            child: Obx(
                              () => RSText(
                                "Q-${currentQuestionIndex.value + 1}",
                                style: TStyle.f16_B.styleWith(
                                  color: const Color(0xff1B1B1B),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          height: 30,
                          width: 35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: RSColor.cbtGreenAccent.withOpacity(0.18),
                          ),
                          child: Center(
                            child: RSText(
                              "+1",
                              style: TStyle.f12_B.styleWith(
                                color: const Color(0xff1B1B1B),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),
                        Container(
                          height: 25,
                          width: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Colors.redAccent.withOpacity(0.16),
                          ),
                          child: Center(
                            child: RSText(
                              "-0.25",
                              style: TStyle.f12_B.styleWith(
                                color: const Color(0xff1B1B1B),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),
                        SizedBox(
                          height: 30,
                          width: 85,
                          child: Row(
                            children: [
                              Icon(Icons.alarm, color: RSColor.cbtTeal),
                              const SizedBox(width: 5),
                              Expanded(
                                child: StreamBuilder<int>(
                                  stream: questionTimer.rawTime,
                                  initialData: questionTimer.rawTime.value,
                                  builder: (context, snapshot) {
                                    final value = snapshot.data ?? 0;
                                    final displayTime =
                                        StopWatchTimer.getDisplayTime(
                                          value,
                                          hours: false,
                                          minute: true,
                                          second: true,
                                          milliSecond: false,
                                        );

                                    return RSText(
                                      displayTime,
                                      style: TStyle.f14_B.styleWith(
                                        color: const Color(0xff1B1B1B),
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        InkWell(
                          onTap: _openQuestionPalette,
                          borderRadius: BorderRadius.circular(4),
                          child: Container(
                            height: 33,
                            width: 27,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: RSColor.cbtTeal),
                            ),
                            child: Icon(
                              Icons.remove_red_eye_outlined,
                              color: RSColor.cbtTeal,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),

                        // const Icon(Icons.more_vert, color: Colors.black),
                        Obx(
                          () => PopupMenuButton<String>(
                            tooltip: "Change Language",

                            onSelected: (value) {
                              controller.selectedLanguage.value = value;
                            },

                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "English",
                                child: Row(
                                  children: [
                                    Text(
                                      "A",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text("English"),
                                  ],
                                ),
                              ),

                              const PopupMenuItem(
                                value: "Hindi",
                                child: Row(
                                  children: [
                                    Text(
                                      "अ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text("Hindi"),
                                  ],
                                ),
                              ),
                            ],

                            child: Container(
                              height: 33,
                              width: 27,
                              padding: const EdgeInsets.symmetric(vertical: 5),

                              decoration: BoxDecoration(
                                border: Border.all(color: RSColor.cbtTeal),
                                borderRadius: BorderRadius.circular(4),
                              ),

                              child: Text(
                                controller.selectedLanguage.value == "Hindi"
                                    ? "अ"
                                    : "A",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: RSColor.cbtTeal,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),

            const Divider(height: 1),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),

                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (controller.subjects.isEmpty) {
                    return const Center(child: Text("No Questions Found"));
                  }

                  if (subjectAnswers[selectedSubjectIndex.value]!.length !=
                      controller
                          .subjects[selectedSubjectIndex.value]
                          .questions
                          .length) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final int qIndex = currentQuestionIndex.value;
                  if (qIndex >=
                      controller
                          .subjects[selectedSubjectIndex.value]
                          .questions
                          .length) {
                    return const SizedBox();
                  }

                  final questionList =
                      controller.subjects[selectedSubjectIndex.value].questions;

                  if (questionList.isEmpty) {
                    return const Center(child: Text("No Questions Found"));
                  }

                  if (qIndex >= questionList.length) {
                    return const SizedBox();
                  }

                  final currentQuestion = questionList[qIndex];

                  final options = [
                    currentQuestion.option1 ?? "",
                    currentQuestion.option2 ?? "",
                    currentQuestion.option3 ?? "",
                    currentQuestion.option4 ?? "",
                  ];

                  return Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(color: Colors.white),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RSText(
                              "Question ${globalQuestionNumber.value}",
                              style: TStyle.f12_B.styleWith(
                                color: RSColor.cbtTeal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            RSText(
                              // currentQuestion["question"]?.toString() ?? "",
                              currentQuestion.question ?? "",
                              style: TStyle.f16_B.styleWith(
                                color: const Color(0xff1B1B1B),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 14),
                            ...List.generate(options.length, (optionIndex) {
                              return Obx(
                                () => Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color:
                                          subjectAnswers[selectedSubjectIndex
                                                      .value]![qIndex]
                                                  .value ==
                                              optionIndex
                                          ? RSColor.cbtTeal
                                          : Colors.grey.shade300,
                                    ),
                                    color:
                                        subjectAnswers[selectedSubjectIndex
                                                    .value]![qIndex]
                                                .value ==
                                            optionIndex
                                        ? RSColor.cbtTeal.withOpacity(0.06)
                                        : Colors.white,
                                  ),
                                  child: RadioListTile<int>(
                                    dense: isSmall,
                                    activeColor: RSColor.cbtTeal,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    title: RSText(
                                      options[optionIndex],
                                      style: TStyle.f14_M.styleWith(
                                        color: const Color(0xff1B1B1B),
                                      ),
                                    ),
                                    value: optionIndex,
                                    groupValue:
                                        subjectAnswers[selectedSubjectIndex
                                                .value]![qIndex]
                                            .value,

                                    onChanged: (value) async {
                                      if (value == null) return;

                                      subjectAnswers[selectedSubjectIndex
                                                  .value]![qIndex]
                                              .value =
                                          value;

                                      int globalIndex = 0;

                                      for (
                                        int i = 0;
                                        i < selectedSubjectIndex.value;
                                        i++
                                      ) {
                                        globalIndex += controller
                                            .subjects[i]
                                            .questions
                                            .length;
                                      }

                                      allAnswers[globalIndex + qIndex].value =
                                          value;

                                      final token = await prefHandler
                                          .getLoginToken();

                                      await controller.saveAnswer(
                                        token: token ?? "",
                                        testId: widget.testId,
                                        question: currentQuestion,
                                        selectedOption: value,
                                        timeTaken:
                                            questionTimer.rawTime.value ~/ 1000,
                                        isFinalSubmit: false,
                                      );
                                    },

                                    // onChanged: (value) async {
                                    //
                                    //   if (value == null) return;
                                    //
                                    //   selectedAnswers[qIndex].value = value;
                                    //
                                    //   final token = await prefHandler.getLoginToken();
                                    //
                                    //   await controller.saveAnswer(
                                    //     token: token ?? "",
                                    //     testId: widget.testId,
                                    //     question: currentQuestion,
                                    //     selectedOption: value,
                                    //     timeTaken: questionTimer.rawTime.value ~/ 1000,
                                    //     isFinalSubmit: false,
                                    //   );
                                    //
                                    //   // Timer Reset
                                    //   _resetQuestionTimer();
                                    //
                                    // },
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            const Divider(height: 1),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey.shade200,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      onPressed: _goToPreviousQuestion,
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: RSText(
                          "Previous",
                          style: TStyle.f16_B.styleWith(
                            color: const Color(0xff1B1B1B),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _handleBottomButton,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: RSColor.cbtTeal,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),

                        // child: Obx(
                        //   () => RSText(
                        //     currentQuestionIndex.value == controller.subjects[selectedSubjectIndex.value].questions.length - 1
                        //         ? "Submit"
                        //         : "Save & Next",
                        //     style: TStyle.f16_B.styleWith(color: Colors.white),
                        //   ),
                        // ),
                        child: Obx(() {
                          if (controller.subjects.isEmpty ||
                              selectedSubjectIndex.value >=
                                  controller.subjects.length) {
                            return RSText(
                              "Save & Next",
                              style: TStyle.f16_B.styleWith(
                                color: Colors.white,
                              ),
                            );
                          }

                          final questions = controller
                              .subjects[selectedSubjectIndex.value]
                              .questions;

                          if (questions.isEmpty) {
                            return RSText(
                              "Save & Next",
                              style: TStyle.f16_B.styleWith(
                                color: Colors.white,
                              ),
                            );
                          }

                          final isLastQuestion =
                              currentQuestionIndex.value >=
                              questions.length - 1;

                          final isLastSubject =
                              selectedSubjectIndex.value ==
                              controller.subjects.length - 1;

                          return RSText(
                            isLastQuestion
                                ? (isLastSubject
                                      ? "Final Submit"
                                      : "Submit Section")
                                : "Save & Next",
                            style: TStyle.f16_B.styleWith(color: Colors.white),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _showInstructionDialog() {
    Get.dialog(
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        color: RSColor.cbtTeal.withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.info_outline,
                        color: RSColor.cbtTeal,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: RSText(
                        "Test Instructions",
                        style: TStyle.f18_B.styleWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff1B1B1B),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                _instructionPoint("Total duration of exam is 30 minutes."),
                _instructionPoint("Each question has only one correct answer."),
                _instructionPoint("Correct answer: +1 mark."),
                _instructionPoint("Wrong answer: -0.25 mark."),
                _instructionPoint(
                  "Unanswered questions will be counted as skipped.",
                ),
                _instructionPoint(
                  "Question timer ends, then next question opens automatically.",
                ),
                _instructionPoint(
                  "When exam time is over, test will auto submit.",
                ),
                _instructionPoint(
                  "You can open question palette and jump to any question.",
                ),
                _instructionPoint(
                  "Tap Submit when you are ready to finish the test.",
                ),

                const SizedBox(height: 22),

                SizedBox(
                  width: double.infinity,
                  child: InkWell(
                    onTap: () => Get.back(),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: RSColor.cbtTeal,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: RSText(
                          "Got it",
                          style: TStyle.f14_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  Widget _instructionPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            height: 8,
            width: 8,
            decoration: BoxDecoration(
              color: RSColor.cbtTeal,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RSText(
              text,
              style: TStyle.f14_M.styleWith(
                color: const Color(0xff444444),
                fontWeight: FontWeight.w500,
              ),
              maxLine: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectItem(String title, bool isSelected, bool isWeb) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: isWeb ? 20 : 4, vertical: 6),
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 20 : 14,
        vertical: isWeb ? 8 : 6,
      ),
      decoration: BoxDecoration(
        color: isSelected ? RSColor.cbtTeal : RSColor.cbtTeal.withOpacity(0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: RSText(
        title,
        style: TStyle.f12_B.styleWith(
          color: isSelected ? Colors.white : RSColor.cbtTeal,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class QuestionPalettePage extends StatelessWidget {
  final int questionsCount;
  final RxInt currentQuestionIndex;
  final List<RxInt> selectedAnswers;
  final RxInt globalQuestionNumber;
  final Function(int index) onQuestionTap;
  final VoidCallback onSubmitTap;

  const QuestionPalettePage({
    super.key,
    required this.questionsCount,
    required this.currentQuestionIndex,
    required this.selectedAnswers,
    required this.globalQuestionNumber,
    required this.onQuestionTap,
    required this.onSubmitTap,
  });

  int get answeredCount =>
      selectedAnswers.where((element) => element.value != -1).length;

  int get notAnsweredCount =>
      selectedAnswers.where((element) => element.value == -1).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F8),
      appBar: AppBar(
        backgroundColor: RSColor.cbtTeal,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: RSText(
          "Back to Questions",
          style: TStyle.f16_B.styleWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Obx(
                () => Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                    border: Border.all(
                      color: RSColor.cbtTeal.withOpacity(0.08),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RSText(
                            "Questions : $questionsCount",
                            style: TStyle.f16_B.styleWith(
                              color: const Color(0xff1B1B1B),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.info_outline, color: RSColor.cbtTeal),
                              const SizedBox(width: 6),
                              RSText(
                                "Question Palette",
                                style: TStyle.f14_B.styleWith(
                                  color: RSColor.cbtTeal,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                paletteInfoRow(
                                  Colors.green,
                                  "$answeredCount",
                                  "Answered",
                                ),
                                const SizedBox(height: 20),
                                notVisitedRow(
                                  "$notAnsweredCount",
                                  "Not Answered",
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              children: [
                                paletteInfoRow(
                                  RSColor.cbtTeal,
                                  "${globalQuestionNumber.value}",
                                  "Current Question",
                                ),
                                const SizedBox(height: 20),
                                paletteInfoRow(
                                  Colors.orange,
                                  "$questionsCount",
                                  "Total Questions",
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                  border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: questionsCount,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 60,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final questionNumber = index + 1;
                    final bool isCurrent = currentQuestionIndex.value == index;
                    final bool isAnswered = index < selectedAnswers.length
                        ? selectedAnswers[index].value != -1
                        : false;

                    Color bgColor = Colors.white;
                    Color borderColor = RSColor.cbtTeal.withOpacity(0.20);
                    Color textColor = const Color(0xff1B1B1B);

                    if (isCurrent) {
                      bgColor = RSColor.cbtTeal;
                      borderColor = RSColor.cbtTeal;
                      textColor = Colors.white;
                    } else if (isAnswered) {
                      bgColor = Colors.green.withOpacity(0.12);
                      borderColor = Colors.green;
                      textColor = Colors.green.shade700;
                    }

                    return InkWell(
                      onTap: () {
                        if (index < selectedAnswers.length) {
                          onQuestionTap(index);
                        }
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bgColor,
                          border: Border.all(color: borderColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: RSText(
                          "$questionNumber",
                          style: TStyle.f16_B.styleWith(
                            color: textColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),
              InkWell(
                onTap: onSubmitTap,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: double.infinity,
                  height: 54,
                  decoration: BoxDecoration(
                    color: RSColor.cbtTeal,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: RSColor.cbtTeal.withOpacity(0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: RSText(
                      "Submit Test",
                      style: TStyle.f14_B.styleWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget paletteInfoRow(Color color, String count, String text) {
  return Row(
    children: [
      Container(
        height: 36,
        width: 36,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: RSText(
          count,
          style: TStyle.f12_B.styleWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: RSText(
          text,
          style: TStyle.f14_M.styleWith(
            color: const Color(0xff1B1B1B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ],
  );
}

Widget notVisitedRow(String count, String text) {
  return Row(
    children: [
      Container(
        height: 40,
        width: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: RSColor.cbtTeal.withOpacity(0.20)),
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: RSText(
          count,
          style: TStyle.f14_B.styleWith(
            color: const Color(0xff1B1B1B),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: RSText(
          text,
          style: TStyle.f14_M.styleWith(
            color: const Color(0xff1B1B1B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ],
  );
}

class AppDialog {

  static void show({
    required String title,
    required String message,
    String positiveText = "OK",
    String? negativeText,
    VoidCallback? onPositive,
    VoidCallback? onNegative,
    IconData icon = Icons.info_outline_rounded,
    Color iconColor = Colors.orange,
  }) {

    Get.dialog(

      Dialog(

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        child: Padding(

          padding: const EdgeInsets.all(22),

          child: Column(

            mainAxisSize: MainAxisSize.min,

            children: [

              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 36,
                  color: iconColor,
                ),
              ),

              const SizedBox(height: 18),

              RSText(
                title,
                textAlign: TextAlign.center,
                style: TStyle.f18_B.styleWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff1F2937),
                ),
              ),

              const SizedBox(height: 10),

              RSText(
                message,
                textAlign: TextAlign.center,
                style: TStyle.f14_B.styleWith(
                  color: Colors.grey.shade700,
                ),
              ),

              const SizedBox(height: 28),

              Row(

                children: [

                  if (negativeText != null)

                    Expanded(

                      child: InkWell(

                        onTap: (){

                          Get.back();

                          onNegative?.call();

                        },

                        borderRadius: BorderRadius.circular(16),

                        child: Container(

                          height: 50,

                          decoration: BoxDecoration(

                            borderRadius: BorderRadius.circular(16),

                            border: Border.all(
                              color: RSColor.cbtTeal,
                            ),

                          ),

                          child: Center(

                            child: RSText(

                              negativeText,

                              style: TStyle.f14_B.styleWith(
                                color: RSColor.cbtTeal,
                                fontWeight: FontWeight.w700,
                              ),

                            ),

                          ),

                        ),

                      ),

                    ),

                  if (negativeText != null)

                    const SizedBox(width: 12),

                  Expanded(

                    child: InkWell(

                      onTap: (){

                        Get.back();

                        onPositive?.call();

                      },

                      borderRadius: BorderRadius.circular(16),

                      child: Container(

                        height: 50,

                        decoration: BoxDecoration(

                          color: RSColor.cbtTeal,

                          borderRadius: BorderRadius.circular(16),

                          boxShadow: [

                            BoxShadow(

                              color: RSColor.cbtTeal.withOpacity(.25),

                              blurRadius: 10,

                              offset: const Offset(0,4),

                            ),

                          ],

                        ),

                        child: Center(

                          child: RSText(

                            positiveText,

                            style: TStyle.f14_B.styleWith(

                              fontWeight: FontWeight.w700,

                              color: Colors.white,

                            ),

                          ),

                        ),

                      ),

                    ),

                  ),

                ],

              ),

            ],

          ),

        ),

      ),

      barrierDismissible: false,

    );

  }

}
