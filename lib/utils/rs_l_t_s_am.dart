import 'dart:io';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widget/rs_t_i_b.dart';
import '../constants/rs_c.dart';
import '../widget/styles/rs_style.dart';

abstract class RSLTSAM {
  ///LOG******************\\\\\\\\\\\\\\\\\\\\\\\



  static void reosparkLog(String logMsg,
      {String logAt = "", String fileName = ""}) {
    if (kDebugMode) {
      print("""
      ---------- ReoSpark  LOG ---------------
      File Name: $fileName
      Function/Class: $logAt
      --------------***-----------------
      MESSAGE:  ->  $logMsg
      ----------------------------------
      """);
    }
  }




  static void showSnack({String message="",
    ContentType contentType = ContentType.success,String title="Alert!!"}) {
    var snackBar = SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,

      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        inMaterialBanner: true,
        title: title,
        message: message,
        contentType: contentType,
      ),
    );
    ScaffoldMessenger.of(Get.context!)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }



  //AlertMessae****************\\\\\\\\\
  static showPresenceAlertL({
    required String title,
    required String message,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    required void Function() onConfirm,
    required void Function() onCancel,
  }) {
    Get.defaultDialog(
      backgroundColor: Colors.white,
      cancelTextColor: Colors.red,
      confirmTextColor: Colors.white,
      title: "",
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      radius: 12,
      titlePadding: EdgeInsets.zero,
      titleStyle: const TextStyle(fontSize: 0),
      content: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber_outlined,
              // Alert icon for better visibility
              size: 40,
              color: Colors.red,
            ),
            if (title != null) const SizedBox(height: 7),
            if (title != null)
              RSText(
                title,
                style: TStyle.f16_B.styleWith(
                    color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 8),
            if (message != null)
              RSText(
                message,
                style: TStyle.f14_R.styleWith(
                    color: Colors.black87, fontWeight: FontWeight.w400),
                maxLine: 2,
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: cancelText.isNotEmpty,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: RSText(
                        cancelText,
                        style: TStyle.f14_R.styleWith(
                            color: Colors.black87, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Visibility(
                  visible: confirmText.isNotEmpty,
                  child: InkWell(
                    onTap: onConfirm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: RSText(
                        confirmText,
                        style: TStyle.f14_R.styleWith(
                            color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static showPresenceAlert({
    required String title,
    required String message,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    required void Function() onConfirm,
    required void Function() onCancel,
  }) {
    Get.defaultDialog(
      title: "",
      contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 0),
      radius: 8,
      titlePadding: EdgeInsets.zero,
      titleStyle: TextStyle(fontSize: 0),
      content: Column(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 32, top: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  title,
                  style: TStyle.f14_B.style,
                ),
                SizedBox(height: 16),
                RSText(
                  message,
                  style: TStyle.f12_R.style,
                  maxLine: 5,
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Visibility(
                  visible: cancelText.isNotEmpty,
                  child: Expanded(
                    flex: 6,
                    child: ElevatedButton(
                      onPressed: onCancel,
                      child: Text(
                        cancelText,
                        style: TStyle.f14_R.styleWith(
                          color: RSColor.secondarySoft,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: RSColor.primaryExtraSoft,
                        elevation: 0,
                        // onPrimary: CodebrightColor.primary,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Visibility(
                  visible: confirmText.isNotEmpty,
                  child: Expanded(
                    flex: 6,
                    child: ElevatedButton(
                      onPressed: onConfirm,
                      child: Text(
                        confirmText,
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: RSColor.primary,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        elevation: 0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
