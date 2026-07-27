import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/rs_c.dart';


class CommonLoader {

  static void show() {

    if (Get.isDialogOpen == true) return;

    Get.dialog(
      PopScope(
        canPop: false,
        child: Center(
          child:  CircularProgressIndicator(
            color: RSColor.cbtTeal,
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  static void hide() {

    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}