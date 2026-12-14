import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../app_route/app_pages.dart';

class OlympiadInstructionsController extends GetxController {
  late TextEditingController participationIdController;

  // States
  RxBool isVerified = false.obs;
  RxBool isAgreed = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    participationIdController = TextEditingController(text: "WO-2026-8842");
  }

  void toggleAgreement(bool? value) {
    if (value != null) {
      isAgreed.value = value;
    }
  }

  void verifyParticipationId() {
    String id = participationIdController.text.trim();
    if (id.isEmpty) {
      Get.snackbar(
        "ID Required",
        "Please enter your Participation ID.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    Future.delayed(const Duration(milliseconds: 600), () {
      isLoading.value = false;
      isVerified.value = true;
      Get.snackbar(
        "Verified",
        "Participation ID successfully verified!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.teal,
        colorText: Colors.white,
      );
    });
  }

  void startOlympiadTest() {
    if (participationIdController.text.trim().isEmpty || !isVerified.value) {
      Get.snackbar(
        "Verification Required",
        "Please enter and verify your Participation ID to start the Olympiad.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    Get.toNamed(Routes.OLYMPIAD_QUIZ);
  }

  @override
  void onClose() {
    participationIdController.dispose();
    super.onClose();
  }
}