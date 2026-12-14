// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:rank_crackers/splash/splash_controller.dart';
//
// class SplashView extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     Get.put(SplashController());
//     return SplashViewState();
//   }
// }
//
// class SplashViewState extends GetView<SplashController> {
//   final String text = "";
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration:  BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               Color(0xff10808C).withOpacity(0.5),
//               Color(0xff46A765).withOpacity(0.5),
//             ],
//             begin: Alignment.topCenter,
//             // Start position of the gradient
//             end: Alignment.bottomCenter,
//           ),
//         ),
//           child: Center(
//           child: Image.asset("assets/Images/logo.png",height:500,width: 500,),
//         ),
//       ),
//     );
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rank_crackers/splash/splash_controller.dart';

class SplashView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
    return SplashViewState();
  }
}

class SplashViewState extends GetView<SplashController> {
  @override
  Widget build(BuildContext context) {
    // Screen ki height nikalne ke liye taaki positioning aasan ho
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      // Stack ka use kiya hai taaki background ke upar logo place kar sakein
      body: Stack(
        children: [
          // 1. Background Image (Sabse pehle aur poori screen par)
          Positioned.fill(
            child: Image.asset(
              "assets/Images/splash_bg.png",
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            top: screenHeight * 0.35,
            left: 0,
            right: 0,

            child: Image.asset(
              "assets/Images/logo.png",
              width: 175,
              height: 175,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}