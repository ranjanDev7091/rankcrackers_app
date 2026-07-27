import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../constants/rs_u.dart';
abstract class RSFIMethod {
  static List<TextInputFormatter> getDoubleFormatter({double? maxValue}) => [
        _DoubleTextInputFormatter(maxValue: maxValue),
        FilteringTextInputFormatter.allow(RegExp('[1234567890.]'))
      ];

  static List<TextInputFormatter> getIntFormatter({double? maxValue}) => [
        _IntTextInputFormatter(maxValue: maxValue),
        FilteringTextInputFormatter.allow(RegExp('[1234567890]'))
      ];

  static String getStringInitials(String name) {
    if (name.isNotEmpty) {
      List<String> splittedNames = name.split(" ");
      String getInitial(String n) =>
          n.isNotEmpty ? n.substring(0, 1).toUpperCase() : n;
      if (splittedNames.length > 1) {
        return "${getInitial(splittedNames[0])}${getInitial(splittedNames[1])} ";
      } else {
        return getInitial(name);
      }
    } else {
      return "";
    }
  }

  // static String getUrlByMenu(
  //     {required MenuModel menu,
  //     String employeeId = "",
  //     String formId = "",
  //     String click_url = ""}) {
  //   return menu.prMenu != null
  //       ? RSUrls.base_url_web_form(
  //           click_url.isEmpty ? menu.prFormUrl! : click_url,
  //           employeeID: employeeId,
  //           formID: formId)
  //       : RSUrls.base_url_web_form("2");
  // }

  // static Widget getImagePath(String menuCode) {
  //   final HomeController controller = Get.find();
  //   final CbtLFController cbtLfcontroller = Get.find();
  //   return Container(
  //     height: Get.height,
  //     width: Get.width,
  //     padding: EdgeInsets.only(top: 50),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         if (menuCode == 'CBT_DWR_PLAN') ...[
  //           Container(
  //             width: Get.width,
  //             padding: EdgeInsets.only(left: 20),
  //             child: Image.asset(
  //               'assets/images/Group372.png',
  //             ),
  //           ),
  //           const SizedBox(height: 20),
  //           RSText(
  //             'No Plans',
  //             style: const TextStyle(
  //               color: Color(0xff003D67),
  //               fontWeight: FontWeight.w700,
  //               fontSize: 32,
  //               fontFamily: 'League Spartan',
  //             ),
  //           ),
  //           RSText(
  //             'Today !',
  //             style: const TextStyle(
  //               color: Color(0xff003D67),
  //               fontWeight: FontWeight.w700,
  //               fontSize: 32,
  //               fontFamily: 'League Spartan',
  //             ),
  //           ),
  //         ] else if (menuCode == 'CBT_VISIT_CALL') ...[
  //           Container(
  //             padding: EdgeInsets.only(left: 20),
  //             width: Get.width,
  //             child: Image.asset(
  //               'assets/images/visitcall.png',
  //               fit: BoxFit.cover,
  //             ),
  //           ),
  //           const SizedBox(height: 20),
  //           RSText(
  //             'No Visit Calls',
  //             style: const TextStyle(
  //               color: Color(0xff003D67),
  //               fontWeight: FontWeight.w700,
  //               fontSize: 32,
  //               fontFamily: 'League Spartan',
  //             ),
  //           ),
  //           RSText(
  //             'Scheduled!',
  //             style: const TextStyle(
  //               color: Color(0xff003D67),
  //               fontWeight: FontWeight.w700,
  //               fontSize: 32,
  //               fontFamily: 'League Spartan',
  //             ),
  //           ),
  //         ] else if (menuCode == 'CBT_EXPENSE') ...[
  //           Image.asset('assets/images/Group.png'),
  //           const SizedBox(height: 20),
  //           RSText(
  //             'No Expanse',
  //             style: const TextStyle(
  //               color: Color(0xff003D67),
  //               fontWeight: FontWeight.w700,
  //               fontSize: 32,
  //               fontFamily: 'League Spartan',
  //             ),
  //           ),
  //           RSText(
  //             'Created!',
  //             style: const TextStyle(
  //               color: Color(0xff003D67),
  //               fontWeight: FontWeight.w700,
  //               fontSize: 32,
  //               fontFamily: 'League Spartan',
  //             ),
  //           ),
  //         ] else ...[
  //           SizedBox(
  //             height: 20,
  //           ),
  //           Image.asset(
  //             'assets/svg/${menuCode}.png',
  //           ),
  //         ],
  //         const SizedBox(height: 20),
  //         Container(
  //           height: 1,
  //           width: Get.width * 0.8,
  //           decoration: BoxDecoration(color: Colors.grey),
  //         ),
  //         SizedBox(
  //           height: 20,
  //         ),
  //         cbtLfcontroller.isAddVisibility.value
  //             ? RSText(
  //                 'Create one by clicking the Create new button',
  //                 style: TextStyle(
  //                     color: Colors.black,
  //                     fontFamily: 'League Spartan',
  //                     fontSize: 14,
  //                     fontWeight: FontWeight.w400),
  //               )
  //             : SizedBox()
  //       ],
  //     ),
  //   );
  // }



}

///double
class _DoubleTextInputFormatter extends _BaseTextInputFormatter {
  double? maxValue;

  _DoubleTextInputFormatter({this.maxValue}) : super(maxValue: maxValue);

  static String removeAllIllegalChar(String str) {
    return str.replaceAll(RegExp("([^0-9.]+)"), "");
  }

  static String? strToFloat(String str) {
    RegExp regexp = RegExp('^([0-9]+(.[0-9]{0,2})?)');
    if (regexp.hasMatch(str)) {
      return regexp.firstMatch(str)!.group(0);
    }

    return null;
  }

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String oldText = oldValue.text;
    String newText = newValue.text;
    if (newText.indexOf(".") != newText.lastIndexOf(".")) {
      newText = oldText;
    }

    TextSelection textSelection = newValue.selection;
    if (oldText.startsWith("0") &&
        newText.startsWith("0") &&
        !newText.startsWith("0.")) {
      newText = newText.substring(1, newText.length);
    } else if (oldText.length > 0 &&
        newText.startsWith("0") &&
        !newText.startsWith("0.")) {
      newText = newText.substring(1, newText.length);
    } else if (newText == ".") {
      newText = "0.";
      textSelection = new TextSelection.collapsed(offset: newText.length);
    } else {
      newText = removeAllIllegalChar(newText);
      String? newStr = strToFloat(newText);
      if (newStr != null) {
        newText = newStr;
      }
    }

    newText = checkMaxValue(newText);

    return new TextEditingValue(
        text: newText,
        selection: newText == oldText ? oldValue.selection : textSelection);
  }
}

///int
class _IntTextInputFormatter extends _BaseTextInputFormatter {
  double? maxValue;

  _IntTextInputFormatter({this.maxValue}) : super(maxValue: maxValue);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String oldText = oldValue.text;
    String newText = newValue.text;

    if (oldText.startsWith("0") && newText.startsWith("0")) {
      if (newText == "0.") {
        newText = "0";
      } else {
        newText = newText.substring(1, newText.length);
      }
    }

    newText = checkMaxValue(newText);
    return new TextEditingValue(text: newText, selection: newValue.selection);
  }
}

abstract class _BaseTextInputFormatter extends TextInputFormatter {
  double? maxValue;

  _BaseTextInputFormatter({this.maxValue});

  String getDisplayNumber(num? number) {
    if (number == null) return '0';
    String pattern = '###';

    List<String> arr = number.toString().split('\.');

    if (arr.length > 1) {
      if (arr[1].length >= 2) {
        if (arr[1] == '00') {
          pattern = "${pattern}0";
        } else {
          pattern = "${pattern}0.00";
        }
      } else {
        if (arr[1] == '0') {
          pattern = "${pattern}0";
        } else {
          pattern = "${pattern}0.0";
        }
      }
    } else {
      pattern = "${pattern}0";
    }

    return NumberFormat(pattern, "en_US").format(number);
  }

  String checkMaxValue(String value) {
    if (maxValue == null) {
      return value;
    }

    try {
      if (double.parse(value) > maxValue!) {
        return getDisplayNumber(maxValue);
      }
    } catch (e) {
      print(e);
      // return value;
    }

    return value;
  }
}

extension StringCasingExtension on String {
  String get getFirstChar => isNotEmpty ? substring(0, 1).toUpperCase() : this;

  String get toCapWord {
    return length > 1
        ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}'
        : toLowerCase();
  }

  String get toCapWords => replaceAll(RegExp(' +'), ' ')
      .split(' ')
      .map((str) => str.toCapWord)
      .join(' ');

  String get firstChars {
    if (isNotEmpty) {
      List<String> splitted = split(" ");

      if (splitted.length > 1) {
        return "${splitted[0].getFirstChar}${splitted[1].getFirstChar} ";
      } else {
        return getFirstChar;
      }
    } else {
      return "";
    }
  }

  String get normalize {
    return replaceAll("\"", "");
  }
}
