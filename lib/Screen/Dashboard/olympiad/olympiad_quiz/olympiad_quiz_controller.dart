import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';
import 'olympiad_quiz_model.dart';

class OlympiadQuizController extends GetxController {
  // Loading & API States
  RxBool isLoading = true.obs;

  // Quiz Data list
  RxList<QuestionModel> questionsList = <QuestionModel>[].obs;
  RxInt currentIndex = 0.obs;

  // Timer variables (e.g., 20 minutes = 1200 seconds)
  RxInt remainingSeconds = 1200.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    fetchQuizQuestions(); // API Call
    startTimer();
  }

  // 🌐 API Integration Method (Mock / Real API Ready)
  void fetchQuizQuestions() async {
    isLoading.value = true;
    try {
      // TODO: Yahan aap apni Dio ya GetConnect wali API call lagayenge
      // final response = await ApiService.getQuizQuestions();

      // Filhal static mock data daal rahe hain jo screenshot se match kare
      await Future.delayed(const Duration(seconds: 1)); // Network delay simulation

      questionsList.value = [
        QuestionModel(
          id: 1,
          questionText: "Which part of a plant absorbs water from the soil?",
          options: ["Leaf", "Stem", "Root", "Flower"],
          correctOptionIndex: 2,
          //selectedOptionIndex: 2, // Pre-selected as per design image
        ),
        QuestionModel(
          id: 2,
          questionText: "Which gas do plants release during photosynthesis?",
          options: ["Carbon Dioxide", "Oxygen", "Nitrogen", "Hydrogen"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 3,
          questionText: "What is the chemical symbol for water?",
          options: ["CO2", "H2O", "O2", "NaCl"],
          correctOptionIndex: 1,
        ),
      ];

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", "Failed to load questions: $e", backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // Timer Logic
  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        _timer?.cancel();
        submitQuizAutomatically();
      }
    });
  }

  // Format seconds into MM:SS
  String get formattedTimer {
    int minutes = remainingSeconds.value ~/ 60;
    int seconds = remainingSeconds.value % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  // Option Selection
  void selectOption(int optionIndex) {
    questionsList[currentIndex.value].selectedOptionIndex = optionIndex;
    questionsList.refresh();
  }

  // Mark for Review toggle
  void toggleMarkForReview() {
    bool currentStatus = questionsList[currentIndex.value].isMarkedForReview;
    questionsList[currentIndex.value].isMarkedForReview = !currentStatus;
    questionsList.refresh();
  }

  // Navigation
  void nextQuestion() {
    if (currentIndex.value < questionsList.length - 1) {
      currentIndex.value++;
    }
  }

  void previousQuestion() {
    if (currentIndex.value > 0) {
      currentIndex.value--;
    }
  }

  void jumpToQuestion(int index) {
    currentIndex.value = index;
    Get.back(); // Close navigator bottomsheet/dialog if open
  }

  void submitQuiz() {
    _timer?.cancel();
  Get.toNamed(Routes.OLYMPIAD_RESULT);
  }

  void submitQuizAutomatically() {
    Get.snackbar("Time Up!", "Your test has been submitted automatically.", backgroundColor: Colors.red, colorText: Colors.white);
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}