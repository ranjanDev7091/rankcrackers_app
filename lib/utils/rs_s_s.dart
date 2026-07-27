import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class ReoSparkSize {

  static bool getMobile(){
    return Get.size.width<550;
  }
  static bool getTab(){
    return Get.size.width<750;
  }
  static bool getWeb(){
    return Get.size.width>=750;
  }


  static double getSize(double size, BuildContext context) {
    double nSize = size;
    double width = MediaQuery.of(context).size.width;
    if (width <= 320) {
      nSize = size * 0.9;
    } else if (width > 320 && width <= 375) {
      nSize = size * 0.8;
    } else if (width > 375 && width < 480) {
      nSize = size * 0.9;
    } else if (width > 500 && width < 900) {
      nSize = size * 1.1;
    } else {
      nSize = size * 1.1;
    }
    return nSize;
  }


  static double get listTitleHead => 12;

  static double get coloumnTitleHead => 14;

  static double get appBarTitle => 18;

}