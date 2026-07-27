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
  final String text = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff10808C).withOpacity(0.5),
              Color(0xff46A765).withOpacity(0.5),
            ],
            begin: Alignment.topCenter,
            // Start position of the gradient
            end: Alignment.bottomCenter,
          ),
        ),
          child: Center(
          child: Image.asset("assets/Images/logo.png",height:500,width: 500,),
        ),
      ),
    );
  }
}


// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:rank_crackers/splash/splash_controller.dart';
//
// class SplashView extends StatelessWidget {
//   const SplashView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     Get.put(SplashController());
//     return const SplashViewState();
//   }
// }
//
// class SplashViewState extends StatefulWidget {
//   const SplashViewState({super.key});
//
//   @override
//   State<SplashViewState> createState() => _SplashViewStateState();
// }
//
// class _SplashViewStateState extends State<SplashViewState>
//     with TickerProviderStateMixin {
//   final String text = "Rank Crackers";
//
//   late AnimationController _mainController;
//   late AnimationController _rotateController;
//
//   late Animation<double> _logoScale;
//   late Animation<double> _logoOpacity;
//   late Animation<Offset> _textSlide;
//   late Animation<double> _textOpacity;
//   late Animation<double> _ringScale;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _mainController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 2400),
//     );
//
//     _rotateController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 8),
//     )..repeat();
//
//     _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _mainController,
//         curve: const Interval(0.00, 0.50, curve: Curves.easeOutBack),
//       ),
//     );
//
//     _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _mainController,
//         curve: const Interval(0.00, 0.35, curve: Curves.easeIn),
//       ),
//     );
//
//     _ringScale = Tween<double>(begin: 0.7, end: 1.15).animate(
//       CurvedAnimation(
//         parent: _mainController,
//         curve: const Interval(0.10, 0.70, curve: Curves.easeOut),
//       ),
//     );
//
//     _textSlide = Tween<Offset>(
//       begin: const Offset(0, 0.45),
//       end: Offset.zero,
//     ).animate(
//       CurvedAnimation(
//         parent: _mainController,
//         curve: const Interval(0.35, 0.90, curve: Curves.easeOutCubic),
//       ),
//     );
//
//     _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _mainController,
//         curve: const Interval(0.38, 0.88, curve: Curves.easeIn),
//       ),
//     );
//
//     _mainController.forward();
//   }
//
//   @override
//   void dispose() {
//     _mainController.dispose();
//     _rotateController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       body: AnimatedBuilder(
//         animation: Listenable.merge([_mainController, _rotateController]),
//         builder: (context, child) {
//           return Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color(0xff10808C),
//                   Color(0xff46A765),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: Stack(
//               children: [
//                 /// top blur circle
//                 Positioned(
//                   top: -size.height * 0.08,
//                   left: -size.width * 0.18,
//                   child: _glassCircle(
//                     size: size.width * 0.55,
//                     color: Colors.white.withOpacity(0.08),
//                   ),
//                 ),
//
//                 /// bottom blur circle
//                 Positioned(
//                   bottom: -size.height * 0.10,
//                   right: -size.width * 0.20,
//                   child: _glassCircle(
//                     size: size.width * 0.65,
//                     color: Colors.white.withOpacity(0.07),
//                   ),
//                 ),
//
//                 /// rotating subtle element
//                 Positioned.fill(
//                   child: Center(
//                     child: Transform.rotate(
//                       angle: _rotateController.value * 2 * math.pi,
//                       child: Container(
//                         width: size.width * 0.62,
//                         height: size.width * 0.62,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Colors.white.withOpacity(0.06),
//                             width: 1.2,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 Center(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Transform.scale(
//                         scale: _ringScale.value,
//                         child: Container(
//                           width: 170,
//                           height: 170,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: Colors.white.withOpacity(0.08),
//                             border: Border.all(
//                               color: Colors.white.withOpacity(0.16),
//                               width: 1.2,
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.10),
//                                 blurRadius: 30,
//                                 spreadRadius: 3,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//
//                       Transform.translate(
//                         offset: const Offset(0, -170 / 2),
//                         child: Opacity(
//                           opacity: _logoOpacity.value,
//                           child: Transform.scale(
//                             scale: _logoScale.value,
//                             child: Container(
//                               width: 118,
//                               height: 118,
//                               padding: const EdgeInsets.all(18),
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(0.14),
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                   color: Colors.white.withOpacity(0.22),
//                                   width: 1.1,
//                                 ),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.14),
//                                     blurRadius: 26,
//                                     offset: const Offset(0, 10),
//                                   ),
//                                 ],
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(100),
//                                 child: Image.asset(
//                                   "assets/Images/logo.png",
//                                   fit: BoxFit.contain,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//
//                       Transform.translate(
//                         offset: const Offset(0, -46),
//                         child: SlideTransition(
//                           position: _textSlide,
//                           child: FadeTransition(
//                             opacity: _textOpacity,
//                             child: Column(
//                               children: [
//                                 ShaderMask(
//                                   shaderCallback: (bounds) {
//                                     return const LinearGradient(
//                                       colors: [
//                                         Colors.white,
//                                         Color(0xffE7FFF2),
//                                         Colors.white,
//                                       ],
//                                     ).createShader(bounds);
//                                   },
//                                   child: Text(
//                                     text,
//                                     textAlign: TextAlign.center,
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 30,
//                                       fontWeight: FontWeight.w800,
//                                       letterSpacing: 1.2,
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 10),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 14,
//                                     vertical: 6,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white.withOpacity(0.12),
//                                     borderRadius: BorderRadius.circular(30),
//                                     border: Border.all(
//                                       color: Colors.white.withOpacity(0.18),
//                                     ),
//                                   ),
//                                   child: Text(
//                                     "Prepare • Practice • Crack",
//                                     style: TextStyle(
//                                       color: Colors.white.withOpacity(0.92),
//                                       fontSize: 12.5,
//                                       fontWeight: FontWeight.w500,
//                                       letterSpacing: 0.8,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _glassCircle({required double size, required Color color}) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: color,
//       ),
//     );
//   }
// }