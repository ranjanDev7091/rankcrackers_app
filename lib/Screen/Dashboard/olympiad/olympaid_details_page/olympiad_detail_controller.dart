import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OlympiadDetailController extends GetxController {
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getOlympiadDetails();
    });
  }

  void getOlympiadDetails() {
    Future.delayed(const Duration(milliseconds: 500), () {
      isLoading.value = false;
    });
  }
}