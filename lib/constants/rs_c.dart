import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class RSColor {

  static MaterialColor materialPrimaryColor = const MaterialColor(
    0xff066199,//0xff3051A0,
    const <int, Color>{
      10: Color(0xFFF8E9F7),
      50: Color(0xFFF6C9F3),
      100: Color(0xFFF4A4EE),
      200: Color(0xFFD880D0),
      300: Color(0xFFCD79C5),
      400: Color(0xFFBF73B7),
      500: Color(0xFFA866A1),
      600: Color(0xFFA2629B),
      700: Color(0xFF8E5487),
      800: Color(0xFF7A4974),
      900: Color(0xFF5E3859),
    },
  );

  MaterialColor get randomColor =>
      Colors.primaries[Random().nextInt(Colors.primaries.length)];


  static LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF8E5487)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  ////////////////////////////////

  static const Color cbtNewPrimary = Color(0xFF003D67);

  static const Color cbtNewPrimarySoft = Color(0xFF0D9488);

  //////////////////////////////////////

  static Color transparent = Color(0x00000000);
  static Color cboPrimaryDark = Color(0xff00386a);
  static Color cboPrimaryLight = Color(0xFFF4A4EE);
  static Color cboPrimary = Color(0xFFD880D0);
  static Color primary = Color(0xFFA2629B);
  static Color primarySoft = Color(0xFFBF73B7);
  static Color primaryExtraSoft = Color(0xFFEFF3FC);
  static Color secondarySoft = Color(0xFF9D9D9D);
  static Color secondaryExtraSoft = Color(0xFFE9E9E9);
  static Color error = Color(0xFFD00E0E);
  static Color success = Color(0xFF16AE26);
  static Color warning = Color(0xFFEB8600);
  static Color white = Color(0xFFFFFFFF);
  static const Color fontColor = Color(0xFF003D67);
  static const Color cbtGrey = Color(0xFFABA8A8);
  static const Color cbtBlack = Color(0xFF000000);
  static const Color cbtTeal = Color(0xff10808C);
  static const Color cbtGreenAccent =Color(0xff46A765);
  static const Color cbtPrimarColor = Color(0xFFA2629B);
  static Color get borderSideColor => Colors.black26;
  static Color get borderSideFocusedColor => Colors.teal;



  static Color get primaryColor => materialPrimaryColor;

  static Color? colorFromHex(String? hex) {
    if (hex?.isNotEmpty ?? false) {
      return Color(int.parse(hex!.substring(1, 7), radix: 16) + 0xFF000000);
    }
    return null;
  }

}
