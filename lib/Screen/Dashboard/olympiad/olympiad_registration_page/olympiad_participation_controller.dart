// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../app_route/app_pages.dart';
// import '../registration_success_page/olympiad_success_view.dart';
//
// class OlympiadParticipationController extends GetxController {
//   final TextEditingController nameController = TextEditingController(text: "Ranjan");
//   final TextEditingController emailController = TextEditingController(text: "ranjan@example.com");
//   final TextEditingController phoneController = TextEditingController(text: "+916202954533");
//
//   // Static classes list (Class 5 to Class 10)
//   final List<String> classList = ["Class 5", "Class 6", "Class 7", "Class 8", "Class 9", "Class 10"];
//
//   // Selected class
//   RxString selectedClass = "Class 6".obs;
//
//   // Checkbox state (Select / Deselectable)
//   RxBool isConfirmed = false.obs; // By default uncheck rakhte hain taaki user khud select kare
//   RxBool isLoading = false.obs;
//
//   void updateSelectedClass(String newClass) {
//     selectedClass.value = newClass;
//   }
//
//   void toggleConfirmation(bool? value) {
//     if (value != null) {
//       isConfirmed.value = value;
//     }
//   }
//
//   void registerForOlympiad() {
//     // 1. Validation: Check if fields are empty
//     if (nameController.text.trim().isEmpty ||
//         emailController.text.trim().isEmpty ||
//         phoneController.text.trim().isEmpty) {
//       Get.snackbar(
//         "Required Fields Missing",
//         "Please fill in all the required details before registering.",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//         margin: const EdgeInsets.all(12),
//         borderRadius: 12,
//       );
//       return;
//     }
//
//     // 2. Validation: Check if checkbox is selected or not
//     if (!isConfirmed.value) {
//       Get.snackbar(
//         "Agreement Required",
//         "Please confirm the details by checking the confirmation box.",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.orangeAccent,
//         colorText: Colors.white,
//         margin: const EdgeInsets.all(12),
//         borderRadius: 12,
//       );
//       return;
//     }
//
//     // 3. Success Registration flow
//     isLoading.value = true;
//
//     // API Call simulation
//     Future.delayed(const Duration(seconds: 1), () {
//       isLoading.value = false;
//
//       // 👇 YE LINE NAVIGATE KAREGI SUCCESS SCREEN PAR
//       Get.toNamed(Routes.OLYMPIAD_SUCCESS);
//     });
//   }
//
//   @override
//   void onClose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     super.onClose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';

class OlympiadParticipationController extends GetxController {
  final TextEditingController nameController = TextEditingController(text: "Ranjan");
  final TextEditingController emailController = TextEditingController(text: "ranjan@example.com");
  final TextEditingController phoneController = TextEditingController(text: "+916202954533");

  // Static classes list
  final List<String> classList = ["Class 5", "Class 6", "Class 7", "Class 8", "Class 9", "Class 10"];
  RxString selectedClass = "Class 6".obs;

  // Checkbox state
  RxBool isConfirmed = false.obs;
  RxBool isLoading = false.obs;

  // 🔴 Error States for Fields (Red Border control karne ke liye)
  RxBool isNameError = false.obs;
  RxBool isEmailError = false.obs;
  RxBool isPhoneError = false.obs;// Note: Syntax correction for bool

  void updateSelectedClass(String newClass) {
    selectedClass.value = newClass;
  }

  void toggleConfirmation(bool? value) {
    if (value != null) {
      isConfirmed.value = value;
    }
  }

  void registerForOlympiad() {
    // 1. Reset previous errors
    isNameError.value = nameController.text.trim().isEmpty;
    isEmailError.value = emailController.text.trim().isEmpty;
    isPhoneError.value = phoneController.text.trim().isEmpty;

    // 2. Validation Check
    if (isNameError.value || isEmailError.value || isPhoneError.value) {
      Get.snackbar(
        "Required Fields Missing",
        "Please fill in all the highlighted fields.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent.shade100,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
      );
      return;
    }

    // 3. Agreement Checkbox Validation
    if (!isConfirmed.value) {
      Get.snackbar(
        "Agreement Required",
        "Please confirm the details by checking the confirmation box.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent.shade100,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
      );
      return;
    }

    // 4. Success Flow
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      Get.toNamed(Routes.OLYMPIAD_SUCCESS);
    });
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}