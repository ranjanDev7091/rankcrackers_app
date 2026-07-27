import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../mcq_view_page/question_palette_model.dart';

class SolutionController extends GetxController {

  /// Current Question Index
  final RxInt currentQuestion = 0.obs;

  /// Question List
  final RxList<QuestionModel> questions = <QuestionModel>[].obs;

  /// questionId : selectedOption
  final RxMap<int, int> selectedAnswers = <int, int>{}.obs;

  /// Bookmark
  final RxSet<int> bookmarkedQuestions = <int>{}.obs;

  /// Reported Questions
  final RxSet<int> reportedQuestions = <int>{}.obs;

  void setData({
    required List<QuestionModel> data,
    required Map<int, int> answers,
    int index = 0,
  }) {
    questions.assignAll(data);
    selectedAnswers.assignAll(answers);
    currentQuestion.value = index;
  }
  @override
  void onInit() {
    super.onInit();

    questions.assignAll([
      QuestionModel(
        id: 1,
        question: "What is the full form of HTML?",
        option1: "Hyper Trainer Marking Language",
        option2: "Hyper Text Markup Language",
        option3: "Hyper Transfer Markup Language",
        option4: "High Text Mark Language",
        answer: "2",
        solution: """
      <h3>Correct Answer</h3>

      <p><b>Hyper Text Markup Language</b></p>

      <p>
      HTML is the standard markup language used to create web pages.
      It describes the structure of a webpage using elements and tags.
      </p>

      <ul>
      <li>HTML is not a programming language.</li>
      <li>HTML works with CSS and JavaScript.</li>
      </ul>
      """,
        marks: 2,
        negativeMarks: 0.50,
        image: "",
      ),
    ]);

    selectedAnswers.assignAll({
      1: 3, // User selected option 3 (Wrong)
    });

    currentQuestion.value = 0;
  }
  /// Current Question
  // QuestionModel get question => questions[currentQuestion.value];

  QuestionModel get question {
    if (questions.isEmpty) {
      return QuestionModel(
        id: 1,
        question: "What is the full form of HTML?",
        option1: "Hyper Trainer Marking Language",
        option2: "Hyper Text Markup Language",
        option3: "Hyper Transfer Markup Language",
        option4: "High Text Mark Language",
        answer: "2",
        solution: "<p>HTML stands for Hyper Text Markup Language.</p>",
        marks: 2,
        negativeMarks: 0.50,
        image: "",
      );
    }

    return questions[currentQuestion.value];
  }

  /// Total Question
  int get totalQuestions => questions.length;

  /// Progress
  double get progress {
    if (questions.isEmpty) return 0;
    return (currentQuestion.value + 1) / questions.length;
  }

  bool get isFirst => currentQuestion.value == 0;

  bool get isLast => currentQuestion.value == questions.length - 1;

  /// Next
  void nextQuestion() {
    if (!isLast) {
      currentQuestion.value++;
    }
  }

  /// Previous
  void previousQuestion() {
    if (!isFirst) {
      currentQuestion.value--;
    }
  }

  /// Jump
  void jumpToQuestion(int index) {
    if (index >= 0 && index < questions.length) {
      currentQuestion.value = index;
    }
  }

  /// Correct Answer
  String getCorrectAnswer() {
    return question.answer ?? "";
  }

  /// Selected Answer
  int? getSelectedAnswer() {
    return selectedAnswers[question.id];
  }

  /// Option Selected
  bool isSelected(int option) {
    return selectedAnswers[question.id] == option;
  }

  /// Correct Option
  bool isCorrect(int option) {
    return option.toString() == (question.answer ?? "");
  }

  /// Wrong Option
  bool isWrong(int option) {
    return isSelected(option) && !isCorrect(option);
  }

  /// Option Color
  Color optionColor(int option) {
    if (isCorrect(option)) {
      return Colors.green.shade100;
    }

    if (isWrong(option)) {
      return Colors.red.shade100;
    }

    return Colors.white;
  }

  /// Border Color
  Color borderColor(int option) {
    if (isCorrect(option)) {
      return Colors.green;
    }

    if (isWrong(option)) {
      return Colors.red;
    }

    return Colors.grey.shade300;
  }

  /// Palette Color
  Color getQuestionColor(int index) {
    final q = questions[index];

    final selected = selectedAnswers[q.id];

    if (selected == null) {
      return Colors.grey.shade300;
    }

    if (selected.toString() == q.answer) {
      return Colors.green;
    }

    return Colors.red;
  }

  /// Bookmark
  void toggleBookmark() {
    final id = question.id ?? 0;

    if (bookmarkedQuestions.contains(id)) {
      bookmarkedQuestions.remove(id);
    } else {
      bookmarkedQuestions.add(id);
    }
  }

  bool isBookmarked() {
    return bookmarkedQuestions.contains(question.id);
  }

  /// Report
  void reportQuestion() {
    reportedQuestions.add(question.id ?? 0);

    Get.snackbar(
      "Reported",
      "Question reported successfully.",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  //================ Question Status ===================

  bool isAttempted(int index) {
    final q = questions[index];
    return selectedAnswers[q.id] != null;
  }

  bool isAnsweredCorrect(int index) {
    final q = questions[index];
    final selected = selectedAnswers[q.id];

    if (selected == null) return false;

    return selected.toString() == q.answer;
  }

  bool isAnsweredWrong(int index) {
    final q = questions[index];
    final selected = selectedAnswers[q.id];

    if (selected == null) return false;

    return selected.toString() != q.answer;
  }

  Color paletteColor(int index) {
    if (currentQuestion.value == index) {
      return Colors.orange;
    }

    if (isAnsweredCorrect(index)) {
      return Colors.green;
    }

    if (isAnsweredWrong(index)) {
      return Colors.red;
    }

    return Colors.grey.shade400;
  }

  int get attemptedCount {
    return selectedAnswers.length;
  }

  int get correctCount {

    int total = 0;

    for (var q in questions) {

      final ans = selectedAnswers[q.id];

      if (ans != null &&
          ans.toString() == q.answer) {
        total++;
      }
    }

    return total;
  }

  int get wrongCount {

    int total = 0;

    for (var q in questions) {

      final ans = selectedAnswers[q.id];

      if (ans != null &&
          ans.toString() != q.answer) {
        total++;
      }
    }

    return total;
  }

  int get skippedCount {
    return questions.length - attemptedCount;
  }
}