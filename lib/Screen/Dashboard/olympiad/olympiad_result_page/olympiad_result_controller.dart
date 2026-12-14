import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';

class OlympiadResultController extends GetxController {
  // Mock or API Result Data (Aap isko API se bhi fetch kar sakte hain)
  RxString olympiadTitle = "SCIENCE OLYMPIAD".obs;
  RxString scoreText = "6 / 10".obs;
  RxString accuracyText = "85% ACCURACY".obs;
  RxString percentileText = "TOP 6%".obs;
  RxString rankText = "RANK #124".obs;
  RxString totalParticipants = "Among 2,450 Participants".obs;

  RxInt correctCount = 4.obs;
  RxInt incorrectCount = 3.obs;
  RxString timeTaken = "16:42".obs;

  RxString feedbackMessage = "Excellent performance! You're among the top performers.".obs;
  RxString feedbackSubMessage = "Keep practicing to push your rank even higher.".obs;

  // Actions
  void viewSolutions() {
    Get.snackbar(
      "Solutions",
      "Opening detailed answer sheet...",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xff00363A),
      colorText: Colors.white,
    );
    // TODO: Navigate to Solutions screen if needed
  }

  void backToOlympiad() {
    Get.until((route) => route.settings.name == Routes.OLYMPIAD);
  }

  void shareResult() {
    Get.snackbar(
      "Share Result",
      "Preparing your achievement card...",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xff00363A),
      colorText: Colors.white,
    );
  }
}