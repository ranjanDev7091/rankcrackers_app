import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_workers/rx_workers.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:rank_crackers/Screen/register/register_controller.dart';
import 'package:shimmer/shimmer.dart';
import '../../app_route/app_pages.dart';
import '../../constants/rs_c.dart';
import '../../constants/rs_im.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/fonts.dart';
import '../../widget/styles/rs_style.dart';

class RegisterView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(RegisterController());
    return _RegisterViewState();
  }
}

class _RegisterViewState extends GetView<RegisterController> {
  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;

    return LayoutBuilder(
      builder: (context, constraints) {
        controller.updateLayout(Get.width);
        return Obx(() {
          switch (controller.layout.value) {
            case ResponsiveLayout.sm:
              return mdLayout(context: context);
            case ResponsiveLayout.md:
              return mdLayout(context: context);
            case ResponsiveLayout.lg:
              return lgLayout(context: context);
            case ResponsiveLayout.xl:
              return lgLayout(context: context);
            default:
              return lgLayout(context: context);
          }
        });
      },
    );
  }

  Widget forgetPassword(size) {
    return SizedBox(
      height: size.height * 0.03,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          InkWell(
            onTap: () => Get.toNamed(Routes.FORGETPASSWORD),
            child: RSText(
              "Forget Password?",
              style: TStyle.f12_B.styleWith(fontFamily: "Montserrat"),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFooter(size) {
    return Center(
      child: Column(
        children: <Widget>[
          //social logo: facebook, google & apple here
          SizedBox(height: size.height * 0.01),
          SizedBox(
            width: size.width * 0.6,
            height: 40.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // facebook logo here
                Container(
                  alignment: Alignment.center,
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    color: Color.fromRGBO(246, 246, 246, 1),
                  ),
                  child: Image.asset(RSIMethod.bg_bg, width: 30, height: 30),
                ),
                SizedBox(width: 16),

                //google logo here
                Container(
                  alignment: Alignment.center,
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    color: Color.fromRGBO(246, 246, 246, 1),
                  ),
                  child: Image.asset(RSIMethod.web, width: 30, height: 30),
                ),
                SizedBox(width: 16),


                Container(
                  alignment: Alignment.center,
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    color: Color.fromRGBO(246, 246, 246, 1),
                  ),
                  child: Image.asset(RSIMethod.help, width: 30, height: 30),
                ),
              ],
            ),
          ),

          SizedBox(height: size.height * 0.01),
          // InkWell(
          //   onTap: () => Get.offAllNamed(Routes.REGISTER),
          //   child: Text.rich(
          //     TextSpan(
          //       style: TextStyle(fontSize: 12.0, color: Colors.black),
          //       children: [
          //         TextSpan(
          //           text: 'Don’t have an account? ',
          //           style: TextStyle(fontWeight: FontWeight.w500),
          //         ),
          //         TextSpan(
          //           text: 'Sign Up here',
          //           style: TextStyle(
          //             color: Color(0xFFFF7248),
          //             fontWeight: FontWeight.w500,
          //           ),
          //         ),
          //       ],
          //     ),
          //     textAlign: TextAlign.center,
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget lgLayout({required BuildContext context}) {
    return Scaffold(
      backgroundColor: Color(0xffF5FFF7),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    height: Get.height,
                    child: Stack(
                      children: [
                        Container(
                          width: Get.width,
                          height: Get.height,
                          decoration: BoxDecoration(),
                          child: Image.asset(
                            'assets/Images/WebBackground.png',
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 100, top: 20),
                              child: Container(
                                height: 550,
                                width: 550,
                                child: Image.asset("assets/Images/Slogan.png"),
                              ),
                            ),
                          ],
                        ),
                        Positioned(
                          top: -10,
                          left: -10,
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Image.asset(
                              'assets/Images/logo.png',
                              height: 125,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 40,
                          right: 60,
                          child: Container(
                            height: 530,
                            width: 400,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              gradient: LinearGradient(
                                colors: [Color(0xffFFFFFF), Color(0xffF9FFFE)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 30,
                                  spreadRadius: 2,
                                  offset: Offset(0, 14),
                                ),
                                BoxShadow(
                                  color: Color(0xff10808C).withOpacity(0.06),
                                  blurRadius: 18,
                                  offset: Offset(0, 8),
                                ),
                              ],
                              border: Border.all(
                                color: Color(0xff10808C).withOpacity(0.10),
                                width: 1,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: Stack(
                                children: [
                                  Container(color: Colors.white),

                                  Positioned(
                                    bottom: -20,
                                    left: -20,
                                    child: Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(
                                          0xff46A765,
                                        ).withOpacity(0.05),
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 22,
                                      vertical: 5,
                                    ),
                                    child: Obx(() {
                                      if (controller.isLoading.value) {
                                        return _shimmerUI();
                                      }

                                      if (controller.isSignup.value) {
                                        return Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child: Center(
                                                child: SizedBox(
                                                  height: 190,
                                                  width: 190,
                                                  child: ClipRect(
                                                    child: Image.asset(
                                                      "assets/Images/logo.png",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            RSText(
                                              "Create Account",
                                              style: TStyle.f24_R.styleWith(
                                                color: Color(0xff10808C),
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "Montserrat",
                                              ),
                                            ),
                                            SizedBox(height: 18),

                                            _premiumField(
                                              child: SizedBox(
                                                height: 50,
                                                child: RSIText(
                                                  hintText: "Full Name",
                                                  valueText: controller
                                                      .userNameController
                                                      .text,
                                                  controller: controller
                                                      .userNameController,
                                                  borderRadius: 14,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  autofocus: false,
                                                  inputFormatters: [
                                                    LengthLimitingTextInputFormatter(
                                                      100,
                                                    ),
                                                  ],
                                                  prefixIcon: Icon(
                                                    Icons
                                                        .person_outline_rounded,
                                                    color: Color(0xff10808C),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 12),

                                            _premiumField(
                                              child: SizedBox(
                                                height: 50,
                                                child: RSIText(
                                                  hintText: "Email",
                                                  valueText: controller
                                                      .emailController
                                                      .text,
                                                  controller: controller
                                                      .emailController,
                                                  borderRadius: 14,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  autofocus: false,
                                                  inputFormatters: [
                                                    LengthLimitingTextInputFormatter(
                                                      100,
                                                    ),
                                                  ],
                                                  prefixIcon: Icon(
                                                    Icons.email_outlined,
                                                    color: Color(0xff10808C),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 12),

                                            _premiumField(
                                              child: SizedBox(
                                                height: 50,
                                                child: RSIText(
                                                  hintText: "Mobile Number",
                                                  valueText: controller
                                                      .phoneController.value
                                                      .text,
                                                  controller: controller
                                                      .phoneController.value,
                                                  borderRadius: 14,
                                                  keyboardType:
                                                  TextInputType.number,
                                                  autofocus: false,
                                                  inputFormatters: [
                                                    LengthLimitingTextInputFormatter(
                                                      100,
                                                    ),
                                                  ],
                                                  prefixIcon: Icon(
                                                    Icons.phone,
                                                    color: Color(0xff10808C),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 12),

                                            _premiumField(
                                              child: SizedBox(
                                                height: 50,
                                                child: RSIText(
                                                  hintText: "Password",
                                                  valueText: controller
                                                      .passController
                                                      .value
                                                      .text,
                                                  controller: controller
                                                      .passController
                                                      .value,
                                                  borderRadius: 14,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  autofocus: false,
                                                  inputFormatters: [
                                                    LengthLimitingTextInputFormatter(
                                                      100,
                                                    ),
                                                  ],
                                                  prefixIcon: Icon(
                                                    Icons.lock,
                                                    color: Color(0xff10808C),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 12),

                                            _premiumField(
                                              child: SizedBox(
                                                height: 50,
                                                child: RSIText(
                                                  hintText: "Confirm Password",
                                                  valueText: controller
                                                      .passwordcontroller
                                                      .value
                                                      .text,
                                                  controller: controller
                                                      .passwordcontroller
                                                      .value,
                                                  borderRadius: 14,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  autofocus: false,
                                                  inputFormatters: [
                                                    LengthLimitingTextInputFormatter(
                                                      100,
                                                    ),
                                                  ],
                                                  prefixIcon: Icon(
                                                    Icons.check_box,
                                                    color: Color(0xff10808C),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 18),

                                            // _premiumPrimaryButton(
                                            //   text: "Sign Up",
                                            //   onTap: () {},
                                            // ),

                                            _premiumPrimaryButton(
                                              text: "Sign Up",
                                              onTap: () {
                                                controller.signUpUser();
                                              },
                                            ),

                                            SizedBox(height: 10),

                                            TextButton(
                                              onPressed: () {
                                                controller.userNameController.clear();
                                                controller.emailController.clear();
                                                controller.phoneController.value.clear();
                                                controller.passController.value.clear();
                                                controller.passwordcontroller.value.clear();

                                                controller.isSignup.value =
                                                    false;
                                              },
                                              child: RSText(
                                                "Back to Login",
                                                style: TStyle.f14_M.styleWith(
                                                  color: RSColor.cbtTeal,
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: "Montserrat",
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                          ],
                                        );
                                      } else if (controller
                                          .isForgetPassword
                                          .value) {
                                        return Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Center(
                                              child: SizedBox(
                                                height: 140,
                                                width: 140,
                                                child: ClipRect(
                                                  child: Image.asset(
                                                    "assets/Images/logo.png",
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            RSText(
                                              "Reset Password",
                                              style: TStyle.f24_R.styleWith(
                                                color: Color(0xff10808C),
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "Montserrat",
                                              ),
                                            ),
                                            SizedBox(height: 18),

                                            _premiumField(
                                              child: SizedBox(
                                                height: 50,
                                                child: RSIText(
                                                  hintText:
                                                      "Enter Email / Phone",
                                                  valueText: controller
                                                      .userNameController
                                                      .text,
                                                  controller: controller
                                                      .userNameController,
                                                  borderRadius: 14,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  autofocus: false,
                                                  inputFormatters: [
                                                    LengthLimitingTextInputFormatter(
                                                      100,
                                                    ),
                                                  ],
                                                  prefixIcon: Icon(
                                                    Icons
                                                        .person_outline_rounded,
                                                    color: Color(0xff10808C),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 18),

                                            _premiumPrimaryButton(
                                              text: "Send Reset Link",
                                              onTap: () {
                                                controller.forgotPassword(
                                                  controller
                                                      .emailController
                                                      .value
                                                      .text
                                                      .trim(),
                                                );
                                              },
                                            ),
                                            SizedBox(height: 10),

                                            TextButton(
                                              onPressed: () {
                                                controller
                                                        .isForgetPassword
                                                        .value =
                                                    false;
                                              },
                                              child: RSText(
                                                "Back to Login",
                                                style: TStyle.f14_M.styleWith(
                                                  color: RSColor.cbtTeal,
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: "Montserrat",
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      } else if (controller
                                          .isPhoneLogin
                                          .value) {
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Center(
                                              child: SizedBox(
                                                height: 140,
                                                width: 140,
                                                child: ClipRect(
                                                  child: Image.asset(
                                                    "assets/Images/logo.png",
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Center(
                                              child: RSText(
                                                "Aspirant Login",
                                                style: TStyle.f22_R.styleWith(
                                                  color: Color(0xff10808C),
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: "Montserrat",
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 20),

                                            RSText(
                                              "Phone Number",
                                              style: TStyle.f14_M.styleWith(
                                                color: Color(0xff10808C),
                                                fontWeight: FontWeight.w700,
                                                fontFamily: "Montserrat",
                                              ),
                                            ),
                                            SizedBox(height: 8),

                                            Obx(
                                              () => _premiumField(
                                                child: SizedBox(
                                                  height: 50,
                                                  child: RSIText(
                                                    hintText: "",
                                                    valueText: controller
                                                        .phoneController
                                                        .value
                                                        .text,
                                                    controller: controller
                                                        .phoneController
                                                        .value,
                                                    borderRadius: 14,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    inputFormatters: [
                                                      LengthLimitingTextInputFormatter(
                                                        10,
                                                      ),
                                                      FilteringTextInputFormatter
                                                          .digitsOnly,
                                                    ],
                                                    prefixIcon: Center(
                                                      child: Text(
                                                        "+91",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xff10808C,
                                                          ),
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontFamily:
                                                              "Montserrat",
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),

                                            SizedBox(height: 14),

                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    Get.toNamed(Routes.OTP);
                                                  },
                                                  child: RSText(
                                                    "Trouble getting otp ?",
                                                    style: TStyle.f14_M
                                                        .styleWith(
                                                          color: RSColor.error
                                                              .withOpacity(0.6),
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontFamily:
                                                              "Montserrat",
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),

                                            SizedBox(height: 18),

                                            _premiumPrimaryButton(
                                              text: "Send OTP",
                                              onTap: () {
                                                controller.loginUserTA();
                                              },
                                            ),

                                            SizedBox(height: 14),

                                            _premiumOutlineButton(
                                              text:
                                                  "Login with Id and Password",
                                              onTap: () {
                                                controller.isPhoneLogin.value =
                                                    false;
                                                controller.isOtpView.value =
                                                    false;
                                              },
                                            ),
                                            SizedBox(height: 50),
                                          ],
                                        );
                                      } else if (!controller.isOtpView.value) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 10,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Center(
                                                  child: SizedBox(
                                                    height: 190,
                                                    width: 190,
                                                    child: ClipRect(
                                                      child: Image.asset(
                                                        "assets/Images/logo.png",
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Center(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        bottom: 15,
                                                      ),
                                                  child: RSText(
                                                    "Aspirant Login",
                                                    style: TStyle.f24_R
                                                        .styleWith(
                                                          color: Color(
                                                            0xff10808C,
                                                          ),
                                                          fontWeight:
                                                              FontWeight.w800,
                                                      fontFamily: AppFontsNeo.playBold,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              RSText(
                                                "UserId",
                                                style: TStyle.f14_M.styleWith(
                                                  color: Color(0xff10808C),
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: "Montserrat",
                                                ),
                                              ),
                                              SizedBox(height: 6),

                                              _premiumField(
                                                child: SizedBox(
                                                  height: 50,
                                                  child: RSIText(
                                                    hintText: "",
                                                    valueText: controller
                                                        .userNameController
                                                        .text,
                                                    controller: controller
                                                        .userNameController,
                                                    borderRadius: 14,
                                                    keyboardType:
                                                        TextInputType.text,
                                                    autofocus: false,
                                                    inputFormatters: [
                                                      LengthLimitingTextInputFormatter(
                                                        100,
                                                      ),
                                                    ],
                                                    prefixIcon: Icon(
                                                      Icons
                                                          .person_outline_rounded,
                                                      color: Color(0xff10808C),
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              SizedBox(height: 12),

                                              RSText(
                                                "Password",
                                                style: TStyle.f14_M.styleWith(
                                                  color: Color(0xff10808C),
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: "Montserrat",
                                                ),
                                              ),
                                              SizedBox(height: 6),

                                              Obx(
                                                () => _premiumField(
                                                  child: SizedBox(
                                                    height: 50,
                                                    child: RSIText(
                                                      hintText: "",
                                                      valueText: controller
                                                          .passController
                                                          .value
                                                          .text,
                                                      controller: controller
                                                          .passController
                                                          .value,
                                                      borderRadius: 14,
                                                      keyboardType:
                                                          TextInputType
                                                              .visiblePassword,
                                                      autofocus: false,
                                                      obscureText: controller
                                                          .obsecureText
                                                          .value,
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(
                                                          100,
                                                        ),
                                                      ],
                                                      prefixIcon: Icon(
                                                        Icons
                                                            .lock_outline_rounded,
                                                        color: Color(
                                                          0xff10808C,
                                                        ),
                                                      ),
                                                      sufixIcon: InkWell(
                                                        child:
                                                            controller
                                                                .obsecureText
                                                                .value
                                                            ? Icon(
                                                                Icons
                                                                    .visibility_off,
                                                                color: Color(
                                                                  0xff10808C,
                                                                ),
                                                              )
                                                            : Icon(
                                                                Icons
                                                                    .visibility,
                                                                color: Color(
                                                                  0xff10808C,
                                                                ),
                                                              ),
                                                        onTap: () {
                                                          controller
                                                                  .obsecureText
                                                                  .value =
                                                              !controller
                                                                  .obsecureText
                                                                  .value;
                                                          controller.update();
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              SizedBox(height: 8),

                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      controller
                                                              .isForgetPassword
                                                              .value =
                                                          true;
                                                    },
                                                    child: RSText(
                                                      "Forgot Password ?",
                                                      style: TStyle.f14_M
                                                          .styleWith(
                                                            color: RSColor.error
                                                                .withOpacity(
                                                                  0.6,
                                                                ),
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            fontFamily:
                                                                "Montserrat",
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              SizedBox(height: 14),

                                              InkWell(
                                                onTap: () {
                                                  controller.login(context: context);
                                                },
                                                child: MouseRegion(
                                                  onEnter: (_) =>
                                                      controller.isHover.value =
                                                          true,
                                                  onExit: (_) =>
                                                      controller.isHover.value =
                                                          false,
                                                  child: Obx(
                                                    () => AnimatedContainer(
                                                      duration: Duration(
                                                        milliseconds: 220,
                                                      ),
                                                      height: 50,
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              16,
                                                            ),
                                                        gradient: LinearGradient(
                                                          colors:
                                                              controller
                                                                  .isHover
                                                                  .value
                                                              ? [
                                                                  Color(
                                                                    0xff0C6E77,
                                                                  ),
                                                                  Color(
                                                                    0xff39A17A,
                                                                  ),
                                                                ]
                                                              : [
                                                                  Color(
                                                                    0xff10808C,
                                                                  ),
                                                                  Color(
                                                                    0xff46A765,
                                                                  ),
                                                                ],
                                                        ),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color:
                                                                Color(
                                                                  0xff10808C,
                                                                ).withOpacity(
                                                                  controller
                                                                          .isHover
                                                                          .value
                                                                      ? 0.28
                                                                      : 0.20,
                                                                ),
                                                            blurRadius:
                                                                controller
                                                                    .isHover
                                                                    .value
                                                                ? 16
                                                                : 12,
                                                            offset: Offset(
                                                              0,
                                                              8,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      child: Material(
                                                        color:
                                                            Colors.transparent,
                                                        child: InkWell(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                          onTap: () =>
                                                              controller
                                                                  .login(context: context),
                                                          child: Center(
                                                            child: RSText(
                                                              "Login",
                                                              style: TStyle
                                                                  .f18_B
                                                                  .style
                                                                  .copyWith(
                                                                    color: Colors
                                                                        .white,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                    fontFamily:
                                                                        "Montserrat",
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              SizedBox(height: 20),

                                              _premiumOutlineButton(
                                                text: "Login with Phone number",
                                                onTap: () {
                                                  controller
                                                          .isPhoneLogin
                                                          .value =
                                                      true;
                                                  controller.isOtpView.value =
                                                      false;
                                                },
                                              ),

                                              SizedBox(height: 15),

                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  bottom: 12,
                                                  left: 120,
                                                ),
                                                child: Row(
                                                  children: [
                                                    RSText(
                                                      "Don't have an Account?  ",
                                                      style: TStyle.f14_M.style
                                                          .copyWith(
                                                            color: Color(
                                                              0xff10808C,
                                                            ).withOpacity(0.70),
                                                            fontFamily:
                                                                "Montserrat",
                                                          ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        controller.userNameController.clear();
                                                        controller.emailController.clear();
                                                        controller.phoneController.value.clear();
                                                        controller.passController.value.clear();
                                                        controller.passwordcontroller.value.clear();
                                                        controller
                                                                .isSignup
                                                                .value =
                                                            true;
                                                      },
                                                      child: RSText(
                                                        "Sign Up",
                                                        style: TStyle
                                                            .f14_B
                                                            .style
                                                            .copyWith(
                                                              color: Color(
                                                                0xff10808C,
                                                              ),
                                                              fontFamily:
                                                                  "Montserrat",
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      } else {
                                        return Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Center(
                                              child: SizedBox(
                                                height: 140,
                                                width: 140,
                                                child: ClipRect(
                                                  child: Image.asset(
                                                    "assets/Images/logo.png",
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            ),

                                            RSText(
                                              "We just sent an OTP",
                                              style: TStyle.f20_B.styleWith(
                                                color: Color(0xff10808C),
                                                fontFamily: "Montserrat",
                                              ),
                                            ),
                                            SizedBox(height: 8),

                                            RSText(
                                              "Enter OTP",
                                              style: TStyle.f16_M.styleWith(
                                                color: Color(0xff10808C),
                                                fontWeight: FontWeight.w600,
                                                fontFamily: "Montserrat",
                                              ),
                                            ),
                                            SizedBox(height: 18),

                                            CustomOtpField(
                                              length: 4,
                                              clearTrigger:
                                                  controller.clearOtpField,
                                              onSubmit: (otp) {
                                                controller.otpFieldValue = otp;
                                                controller.otpVerify(context:context);
                                              },
                                            ),

                                            SizedBox(height: 20),

                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    controller.isOtpView.value =
                                                        false;
                                                    controller
                                                            .isPhoneLogin
                                                            .value =
                                                        true;
                                                  },
                                                  child: RSText(
                                                    "Back",
                                                    style: TStyle.f16_M
                                                        .styleWith(
                                                          color: Color(
                                                            0xffC14B58,
                                                          ),
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontFamily:
                                                              "Montserrat",
                                                        ),
                                                  ),
                                                ),
                                                Obx(() {
                                                  bool isLast10Sec =
                                                      controller
                                                          .resendSeconds
                                                          .value <=
                                                      10;

                                                  return InkWell(
                                                    onTap:
                                                        controller
                                                            .canResendOtp
                                                            .value
                                                        ? controller.resendOtp
                                                        : null,
                                                    child: RSText(
                                                      controller
                                                              .canResendOtp
                                                              .value
                                                          ? "Resend OTP"
                                                          : "Resend in ${controller.resendSeconds.value}s",
                                                      style: TStyle.f18_M
                                                          .styleWith(
                                                            color:
                                                                controller
                                                                    .canResendOtp
                                                                    .value
                                                                ? Color(
                                                                    0xff10808C,
                                                                  )
                                                                : isLast10Sec
                                                                ? Colors
                                                                      .redAccent
                                                                      .shade200
                                                                : Color(
                                                                    0xff10808C,
                                                                  ),
                                                            fontFamily:
                                                                "Montserrat",
                                                          ),
                                                    ),
                                                  );
                                                }),
                                              ],
                                            ),
                                          ],
                                        );
                                      }
                                    }),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 10,
                          right: 20,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              RSText(
                                'Powered by',
                                style: TStyle.f12_B.style.copyWith(
                                  color: Colors.white.withOpacity(0.7),
                                  fontFamily: "Montserrat",
                                ),
                              ),
                              SizedBox(width: 5),
                              RSText(
                                'Student Advisor Publication Pvt. Ltd.',
                                style: TStyle.f12_B.styleWith(
                                  color: Colors.white,
                                  fontFamily: "Montserrat",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget mdLayout({required BuildContext context}) {
    return Scaffold(
      backgroundColor: RSColor.cbtNewPrimarySoft,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: Get.height,
                    child: Stack(
                      children: [
                      Container(
                      width: Get.width,
                      height: Get.height,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [RSColor.cbtNewPrimarySoft, RSColor.cbtNewPrimary],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Image.asset(
                        "assets/Images/login_background.png",
                        fit: BoxFit.cover,
                      ),
                    ),

                        Positioned(
                          top:20,
                          left: 20,
                          child: Image.asset(
                            "assets/Images/login_page_image1.png",
                            height: 120,
                            fit: BoxFit.contain,
                          ),
                        ),

                        Positioned(
                          top:-20,
                          right: -30,
                          child: Image.asset(
                            "assets/Images/login_page_image2.png",
                            height: 160,
                            fit: BoxFit.contain,
                          ),
                        ),

                    // Positioned(
                    //   top: 60,
                    //   left: 0,
                    //   right: 0,
                    //   child: Center(
                    //     child: Image.asset(
                    //       "assets/Images/logo.png",
                    //       height: 125,
                    //       fit: BoxFit.contain,
                    //     ),
                    //   ),
                    // ),


                        Positioned(
                          top: 170,
                          right: 30,
                          left: 30,
                          child: Center(
                            child: Container(
                              // height:controller.isBackLogin.value?590:453,
                              width: 450,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(28),
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xffFFFFFF),
                                    Color(0xffF9FFFE),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 30,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 14),
                                  ),
                                  BoxShadow(
                                    color: RSColor.cbtNewPrimary.withOpacity(0.15), // Updated shadow color
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                                border: Border.all(
                                  color: RSColor.cbtNewPrimary.withOpacity(0.20), // Updated border color
                                  width: 1,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(28),
                                child: Stack(
                                  children: [
                                    Container(color: Colors.white),

                                    Positioned(
                                      bottom: -20,
                                      left: -20,
                                      child: Container(
                                        height: 100,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: RSColor.cbtNewPrimary.withOpacity(0.10), // Updated inner decoration circle
                                        ),
                                      ),
                                    ),

                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 22,
                                        vertical: 5,
                                      ),
                                      // child: Obx(() {
                                      //   if (controller.isSignup.value) {
                                      //     return _signupSection();
                                      //   } else if (controller
                                      //       .isForgetPassword
                                      //       .value) {
                                      //     return _forgetPasswordSection();
                                      //   } else if (controller
                                      //       .isPhoneLogin
                                      //       .value) {
                                      //     return _phoneLoginSection();
                                      //   } else if (!controller
                                      //       .isOtpView
                                      //       .value) {
                                      //     return _loginSection();
                                      //   } else {
                                      //     return _otpSection();
                                      //   }
                                      // }),
                                      child: Obx(() {
                                        if (controller.isLoading.value) {
                                          return _shimmerUI();
                                        }

                                        if (controller.isSignup.value) {
                                          return _signupSection();
                                        } else if (controller
                                            .isForgetPassword
                                            .value) {
                                          return _forgetPasswordSection();
                                        } else if (controller
                                            .isPhoneLogin
                                            .value) {
                                          return _phoneLoginSection();
                                        } else if (!controller
                                            .isOtpView
                                            .value) {
                                          return _loginSection(context: context);
                                        } else {
                                          return _otpSection(context: context);
                                        }
                                      }),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 5,
                          right: 20,
                          child: Padding(
                            padding: EdgeInsets.all(4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RSText(
                                  'Powered by',
                                  style: TStyle.f12_B.styleWith(
                                    color: RSColor.white.withOpacity(0.7),
                                  ),
                                ),
                                SizedBox(width: 5),
                                RSText(
                                  'ReoSpark Technology Pvt. Ltd.',
                                  style: TStyle.f12_B.styleWith(
                                    color: RSColor.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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



  // Widget _loginSection({required BuildContext context}) {
  //   return Padding(
  //     padding: const EdgeInsets.only(top: 10),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Expanded(
  //           child: Center(
  //             child: SizedBox(
  //               height: 190,
  //               width: 190,
  //               child: ClipRect(
  //                 child: Image.asset(
  //                   "assets/Images/logo.png",
  //                   fit: BoxFit.cover,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //         Center(
  //           child: Padding(
  //             padding: const EdgeInsets.only(bottom: 15),
  //             child: RSText(
  //               "Aspirant Login",
  //               style: TStyle.f24_R.styleWith(
  //                 color: Color(0xff10808C),
  //                 fontWeight: FontWeight.w800,
  //                 fontFamily: "Montserrat",
  //               ),
  //             ),
  //           ),
  //         ),
  //         RSText(
  //           "UserId",
  //           style: TStyle.f14_M.styleWith(
  //             color: Color(0xff10808C),
  //             fontWeight: FontWeight.w700,
  //             fontFamily: "Montserrat",
  //           ),
  //         ),
  //         SizedBox(height: 6),
  //
  //         _premiumField(
  //           child: SizedBox(
  //             height: 50,
  //             child: RSIText(
  //               hintText: "",
  //               valueText: controller.userNameController.text,
  //               controller: controller.userNameController,
  //               borderRadius: 14,
  //               keyboardType: TextInputType.text,
  //               autofocus: false,
  //               inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //               prefixIcon: Icon(
  //                 Icons.person_outline_rounded,
  //                 color: Color(0xff10808C),
  //               ),
  //             ),
  //           ),
  //         ),
  //
  //         SizedBox(height: 12),
  //
  //         RSText(
  //           "Password",
  //           style: TStyle.f14_M.styleWith(
  //             color: Color(0xff10808C),
  //             fontWeight: FontWeight.w700,
  //             fontFamily: "Montserrat",
  //           ),
  //         ),
  //         SizedBox(height: 6),
  //
  //         Obx(
  //           () => _premiumField(
  //             child: SizedBox(
  //               height: 50,
  //               child: RSIText(
  //                 hintText: "",
  //                 valueText: controller.passController.value.text,
  //                 controller: controller.passController.value,
  //                 borderRadius: 14,
  //                 keyboardType: TextInputType.visiblePassword,
  //                 autofocus: false,
  //                 obscureText: controller.obsecureText.value,
  //                 inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //                 prefixIcon: Icon(
  //                   Icons.lock_outline_rounded,
  //                   color: Color(0xff10808C),
  //                 ),
  //                 sufixIcon: InkWell(
  //                   child: controller.obsecureText.value
  //                       ? Icon(Icons.visibility_off, color: Color(0xff10808C))
  //                       : Icon(Icons.visibility, color: Color(0xff10808C)),
  //                   onTap: () {
  //                     controller.obsecureText.value =
  //                         !controller.obsecureText.value;
  //                     controller.update();
  //                   },
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //
  //         SizedBox(height: 8),
  //
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.end,
  //           children: [
  //             InkWell(
  //               onTap: () {
  //                 controller.isForgetPassword.value = true;
  //               },
  //               child: RSText(
  //                 "Forgot Password ?",
  //                 style: TStyle.f14_M.styleWith(
  //                   color: RSColor.error.withOpacity(0.6),
  //                   fontWeight: FontWeight.w700,
  //                   fontFamily: "Montserrat",
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //
  //         SizedBox(height: 14),
  //
  //         InkWell(
  //           onTap: () {
  //             controller.login(context: context);
  //           },
  //           child: MouseRegion(
  //             onEnter: (_) => controller.isHover.value = true,
  //             onExit: (_) => controller.isHover.value = false,
  //             child: Obx(
  //               () => AnimatedContainer(
  //                 duration: Duration(milliseconds: 220),
  //                 height: 50,
  //                 width: double.infinity,
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(16),
  //                   gradient: LinearGradient(
  //                     colors: controller.isHover.value
  //                         ? [Color(0xff0C6E77), Color(0xff39A17A)]
  //                         : [Color(0xff10808C), Color(0xff46A765)],
  //                   ),
  //                   boxShadow: [
  //                     BoxShadow(
  //                       color: Color(
  //                         0xff10808C,
  //                       ).withOpacity(controller.isHover.value ? 0.28 : 0.20),
  //                       blurRadius: controller.isHover.value ? 16 : 12,
  //                       offset: Offset(0, 8),
  //                     ),
  //                   ],
  //                 ),
  //                 child: Material(
  //                   color: Colors.transparent,
  //                   child: InkWell(
  //                     borderRadius: BorderRadius.circular(16),
  //                     onTap: () => controller.login(context: context),
  //                     child: Center(
  //                       child: RSText(
  //                         "Login",
  //                         style: TStyle.f18_B.style.copyWith(
  //                           color: Colors.white,
  //                           fontWeight: FontWeight.w700,
  //                           fontFamily: "Montserrat",
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //
  //         SizedBox(height: 20),
  //
  //         _premiumOutlineButton(
  //           text: "Login with Phone number",
  //           onTap: () {
  //             controller.isPhoneLogin.value = true;
  //             controller.isOtpView.value = false;
  //           },
  //         ),
  //
  //         SizedBox(height: 15),
  //
  //         Padding(
  //           padding: const EdgeInsets.only(bottom: 12),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               RSText(
  //                 "Don't have an Account?  ",
  //                 style: TStyle.f14_M.style.copyWith(
  //                   color: Color(0xff10808C).withOpacity(0.70),
  //                   fontFamily: "Montserrat",
  //                 ),
  //               ),
  //               InkWell(
  //                 onTap: () {
  //                   controller.userNameController.clear();
  //                   controller.emailController.clear();
  //                   controller.phoneController.value.clear();
  //                   controller.passController.value.clear();
  //                   controller.passwordcontroller.value.clear();
  //                   controller.isSignup.value = true;
  //                 },
  //                 child: RSText(
  //                   "Sign Up",
  //                   style: TStyle.f14_B.style.copyWith(
  //                     color: Color(0xff10808C),
  //                     fontFamily: "Montserrat",
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _loginSection({required BuildContext context}) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min,
  //       crossAxisAlignment: CrossAxisAlignment.stretch,
  //       children: [
  //         const SizedBox(height: 10),
  //
  //         Center(
  //           child: Column(
  //             children: [
  //               RSText(
  //                 "Aspirant Login",
  //                 style: TStyle.f24_R.styleWith(
  //                   color: RSColor.cbtTeal,
  //                   fontWeight: FontWeight.w800,
  //                   fontFamily: "Montserrat",
  //                 ),
  //               ),
  //               const SizedBox(height: 6),
  //               RSText(
  //                 "Login to continue your preparation",
  //                 style: TStyle.f14_M.styleWith(
  //                   color: Colors.grey.shade500,
  //                   fontFamily: "Montserrat",
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //         const SizedBox(height: 24),
  //
  //         // 2. User ID Label (Updated Color)
  //         RSText(
  //           "User ID",
  //           style: TStyle.f14_B.styleWith(
  //             color: RSColor.cbtNewPrimary, // Naya Mint-Green Text Color
  //             fontWeight: FontWeight.w700,
  //             fontFamily: "Montserrat",
  //           ),
  //         ),
  //         const SizedBox(height: 8),
  //
  //         // User ID Field (Box Border Color Fixed)
  //         _premiumField(
  //           child: Container(
  //             height: 50,
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(14),
  //               border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5), // Naya Light Mint Border
  //             ),
  //             child: RSIText(
  //               hintText: "Enter your User ID",
  //               valueText: controller.userNameController.text,
  //               controller: controller.userNameController,
  //               borderRadius: 14,
  //               keyboardType: TextInputType.text,
  //               autofocus: false,
  //               inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //               prefixIcon: const Icon(
  //                 Icons.person_outline_rounded,
  //                 color: RSColor.cbtNewPrimary, // Naya Icon Color
  //               ),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //
  //         // 3. Password Label (Updated Color)
  //         RSText(
  //           "Password",
  //           style: TStyle.f14_B.styleWith(
  //             color: RSColor.cbtNewPrimary, // Naya Mint-Green Text Color
  //             fontWeight: FontWeight.w700,
  //             fontFamily: "Montserrat",
  //           ),
  //         ),
  //         const SizedBox(height: 8),
  //
  //         // Password Field (Box Border Color Fixed)
  //         Obx(
  //               () => _premiumField(
  //             child: Container(
  //               height: 50,
  //               decoration: BoxDecoration(
  //                 borderRadius: BorderRadius.circular(14),
  //                 border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5), // Naya Light Mint Border
  //               ),
  //               child: RSIText(
  //                 hintText: "Enter your Password",
  //                 valueText: controller.passController.value.text,
  //                 controller: controller.passController.value,
  //                 borderRadius: 14,
  //                 keyboardType: TextInputType.visiblePassword,
  //                 autofocus: false,
  //                 obscureText: controller.obsecureText.value,
  //                 inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //                 prefixIcon: const Icon(
  //                   Icons.lock_outline_rounded,
  //                   color: RSColor.cbtNewPrimary, // Naya Icon Color
  //                 ),
  //                 sufixIcon: InkWell(
  //                   child: Icon(
  //                     controller.obsecureText.value
  //                         ? Icons.visibility_off_outlined
  //                         : Icons.visibility_outlined,
  //                     color: Colors.grey.shade400,
  //                   ),
  //                   onTap: () {
  //                     controller.obsecureText.value = !controller.obsecureText.value;
  //                     controller.update();
  //                   },
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 10),
  //
  //         // 4. Forgot Password (Updated Color)
  //         Align(
  //           alignment: Alignment.centerRight,
  //           child: InkWell(
  //             onTap: () {
  //               controller.isForgetPassword.value = true;
  //             },
  //             child: RSText(
  //               "Forgot Password?",
  //               style: TStyle.f14_B.styleWith(
  //                 color: RSColor.cbtNewPrimary, // Naya Mint-Green Text Color
  //                 fontWeight: FontWeight.w700,
  //                 fontFamily: "Montserrat",
  //               ),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 24),
  //
  //         // 5. Login Button (Updated Background Color)
  //         InkWell(
  //           onTap: () {
  //             controller.login(context: context);
  //           },
  //           child: MouseRegion(
  //             onEnter: (_) => controller.isHover.value = true,
  //             onExit: (_) => controller.isHover.value = false,
  //             child: Obx(
  //                   () => AnimatedContainer(
  //                 duration: const Duration(milliseconds: 220),
  //                 height: 50,
  //                 width: double.infinity,
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(16),
  //                   color: controller.isHover.value
  //                       ? RSColor.cbtTeal
  //                       : RSColor.cbtNewPrimary,
  //                   boxShadow: [
  //                     BoxShadow(
  //                       color: RSColor.cbtNewPrimary.withOpacity(0.3),
  //                       blurRadius: 12,
  //                       offset: const Offset(0, 6),
  //                     ),
  //                   ],
  //                 ),
  //                 child: Material(
  //                   color: Colors.transparent,
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       RSText(
  //                         "Login",
  //                         style: TStyle.f16_B.styleWith(
  //                           color: Colors.white,
  //                           fontWeight: FontWeight.w700,
  //                           fontFamily: "Montserrat",
  //                         ),
  //                       ),
  //                       const SizedBox(width: 8),
  //                       const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 24),
  //
  //         // 6. OR Divider
  //         // Row(
  //         //   children: [
  //         //     Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
  //         //     Padding(
  //         //       padding: const EdgeInsets.symmetric(horizontal: 10),
  //         //       child: RSText(
  //         //         "OR",
  //         //         style: TStyle.f12_M.styleWith(color: Colors.grey.shade400),
  //         //       ),
  //         //     ),
  //         //     Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
  //         //   ],
  //         // ),
  //         // const SizedBox(height: 24),
  //
  //         // 7. Login with Phone Number Button (Updated Border & Text Color)
  //         // InkWell(
  //         //   onTap: () {
  //         //     controller.isPhoneLogin.value = true;
  //         //     controller.isOtpView.value = false;
  //         //   },
  //         //   borderRadius: BorderRadius.circular(16),
  //         //   child: Container(
  //         //     height: 50,
  //         //     width: double.infinity,
  //         //     decoration: BoxDecoration(
  //         //       borderRadius: BorderRadius.circular(16),
  //         //       border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5), // Naya Light Mint Border
  //         //       color: Colors.transparent,
  //         //     ),
  //         //     child: Row(
  //         //       mainAxisAlignment: MainAxisAlignment.center,
  //         //       children: [
  //         //         const Icon(Icons.phone_android_outlined, color: RSColor.cbtNewPrimary, size: 20),
  //         //         const SizedBox(width: 8),
  //         //         RSText(
  //         //           "Login with Phone Number",
  //         //           style: TStyle.f14_B.styleWith(
  //         //             color: RSColor.cbtNewPrimary, // Naya Text Color
  //         //             fontWeight: FontWeight.w700,
  //         //             fontFamily: "Montserrat",
  //         //           ),
  //         //         ),
  //         //       ],
  //         //     ),
  //         //   ),
  //         // ),
  //         // const SizedBox(height: 24),
  //
  //         // 8. Sign Up Link (Updated Text Color)
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             RSText(
  //               "Don't have an account?  ",
  //               style: TStyle.f14_M.styleWith(
  //                 color: Colors.grey.shade500,
  //                 fontFamily: "Montserrat",
  //               ),
  //             ),
  //             InkWell(
  //               onTap: () {
  //                 controller.userNameController.clear();
  //                 controller.emailController.clear();
  //                 controller.phoneController.value.clear();
  //                 controller.passController.value.clear();
  //                 controller.passwordcontroller.value.clear();
  //                 controller.isSignup.value = true;
  //               },
  //               child: RSText(
  //                 "Sign Up",
  //                 style: TStyle.f14_B.styleWith(
  //                   color: RSColor.cbtNewPrimary, // Naya Mint-Green Text Color
  //                   fontWeight: FontWeight.w700,
  //                   fontFamily: "Montserrat",
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //         const SizedBox(height: 10), // Scroll safety margin
  //       ],
  //     ),
  //   );
  // }

  Widget _loginSection({required BuildContext context}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10),
          Center(
            child: SizedBox(
              height:110, 
              child: Image.asset(
                "assets/Images/logo.png",
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 16),

          Center(
            child: Column(
              children: [
                RSText(
                  "Aspirant Login",
                  style: PjsStyle.f24_R.styleWith(
                    color: RSColor.cbtNewPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                RSText(
                  "Login to continue your preparation",
                  style: PjsStyle.f12_M.styleWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          RSText(
            "USER ID",
            style: PjsStyle.f12_B.styleWith(
              color: RSColor.cbtNewPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),

          _premiumField(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: RSColor.cbtNewPrimarySoft.withOpacity(0.4), width: 1.2), // Teal border
              ),
              child: RSIText(
                hintText: "Enter your User ID",
                valueText: controller.userNameController.text,
                controller: controller.userNameController,
                borderRadius: 12,
                keyboardType: TextInputType.text,
                autofocus: false,
                inputFormatters: [LengthLimitingTextInputFormatter(100)],
                prefixIcon: const Icon(
                  Icons.person_outline_rounded,
                  color:Colors.teal
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          RSText(
            "PASSWORD",
            style: PjsStyle.f12_B.styleWith(
              color: RSColor.cbtNewPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Obx(
                () => _premiumField(
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: RSColor.cbtNewPrimarySoft.withOpacity(0.4), width: 1.2), // Teal border
                ),
                child: RSIText(
                  hintText: "Enter your Password",
                  valueText: controller.passController.value.text,
                  controller: controller.passController.value,
                  borderRadius: 12,
                  keyboardType: TextInputType.visiblePassword,
                  autofocus: false,
                  obscureText: controller.obsecureText.value,
                  inputFormatters: [LengthLimitingTextInputFormatter(100)],
                  prefixIcon: const Icon(
                    Icons.lock_outline_rounded,
                    color:Color(0xFF0D9488)
                  ),
                  sufixIcon: InkWell(
                    child: Icon(
                      controller.obsecureText.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Colors.grey.shade400,
                    ),
                    onTap: () {
                      controller.obsecureText.value = !controller.obsecureText.value;
                      controller.update();
                    },
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: () {
                controller.isForgetPassword.value = true;
              },
              child: RSText(
                "Forgot Password?",
                style: PjsStyle.f12_B.styleWith(
                  color : RSColor.cbtNewPrimarySoft ,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          InkWell(
            onTap: () {
              controller.login(context: context);
            },
            child: MouseRegion(
              onEnter: (_) => controller.isHover.value = true,
              onExit: (_) => controller.isHover.value = false,
              child: Obx(
                    () => AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xFF0D9488),
                    boxShadow: [
                      if (controller.isHover.value)
                        BoxShadow(
                          color: RSColor.cbtNewPrimarySoft.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RSText(
                        "Login",
                        style: PjsStyle.f16_B.styleWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: RSText(
                  "OR",
                  style: PjsStyle.f12_B.styleWith(color: Colors.grey.shade400),
                ),
              ),
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
            ],
          ),
           const SizedBox(height:16),
          // InkWell(
          //   onTap: () {
          //     controller.isPhoneLogin.value = true;
          //     controller.isOtpView.value = false;
          //   },
          //   borderRadius: BorderRadius.circular(12),
          //   child: Container(
          //     height: 50,
          //     width: double.infinity,
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(12),
          //       border: Border.all(color: RSColor.cbtNewPrimarySoft.withOpacity(0.4), width: 1.2), // Teal border
          //       color: Colors.transparent,
          //     ),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.center,
          //       children: [
          //         const Icon(Icons.phone_android_outlined, color: RSColor.cbtNewPrimarySoft, size: 20), // Teal icon
          //         const SizedBox(width: 8),
          //         RSText(
          //           "Login with Phone Number",
          //           style: PjsStyle.f14_B.styleWith(
          //             color: RSColor.cbtNewPrimary, // Dark blue text
          //             fontWeight: FontWeight.w700,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          // const SizedBox(height: 28),

          // 9. Sign Up Link
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RSText(
                "Don't have an account?  ",
                style: PjsStyle.f12_M.styleWith(
                  color: Colors.grey.shade500,
                ),
              ),
              InkWell(
                onTap: () {
                  controller.userNameController.clear();
                  controller.emailController.clear();
                  controller.phoneController.value.clear();
                  controller.passController.value.clear();
                  controller.passwordcontroller.value.clear();
                  controller.isSignup.value = true;
                },
                child: RSText(
                  "Sign Up",
                  style: PjsStyle.f12_B.styleWith(
                    color: RSColor.cbtNewPrimarySoft,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _shimmerUI() {
    return Column(
      children: [
        SizedBox(height: 10),

        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: 55,
            width: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        SizedBox(height: 12),

        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(height: 18, width: 150, color: Colors.white),
        ),

        SizedBox(height: 20),

        for (int i = 0; i < 3; i++) ...[
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: 50,
              margin: EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],

        SizedBox(height: 10),

        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ],
    );
  }

  // Widget _signupSection() {
  //   return Column(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     children: [
  //       Expanded(
  //         child: Center(
  //           child: SizedBox(
  //             height: 190,
  //             width: 190,
  //             child: ClipRect(
  //               child: Image.asset("assets/Images/logo.png", fit: BoxFit.cover),
  //             ),
  //           ),
  //         ),
  //       ),
  //       RSText(
  //         "Create Account",
  //         style: TStyle.f24_R.styleWith(
  //           color: Color(0xff10808C),
  //           fontWeight: FontWeight.w800,
  //           fontFamily: "Montserrat",
  //         ),
  //       ),
  //       SizedBox(height: 18),
  //
  //       _premiumField(
  //         child: SizedBox(
  //           height: 50,
  //           child: RSIText(
  //             hintText: "Full Name",
  //             valueText: controller.userNameController.text,
  //             controller: controller.userNameController,
  //             borderRadius: 14,
  //             keyboardType: TextInputType.text,
  //             autofocus: false,
  //             inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //             prefixIcon: Icon(
  //               Icons.person_outline_rounded,
  //               color: Color(0xff10808C),
  //             ),
  //           ),
  //         ),
  //       ),
  //       SizedBox(height: 12),
  //
  //       _premiumField(
  //         child: SizedBox(
  //           height: 50,
  //           child: RSIText(
  //             hintText: "Email",
  //             valueText: controller.emailController.text,
  //             controller: controller.emailController,
  //             borderRadius: 14,
  //             keyboardType: TextInputType.text,
  //             autofocus: false,
  //             inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //             prefixIcon: Icon(Icons.email_outlined, color: Color(0xff10808C)),
  //           ),
  //         ),
  //       ),
  //
  //
  //       SizedBox(height: 12),
  //
  //       _premiumField(
  //         child: SizedBox(
  //           height: 50,
  //           child: RSIText(
  //             hintText: "Mobile Number",
  //             valueText: controller.phoneController.value.text,
  //             controller: controller.phoneController.value,
  //             borderRadius: 14,
  //             keyboardType: TextInputType.number,
  //             autofocus: false,
  //             inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //             prefixIcon: Icon(Icons.phone, color: Color(0xff10808C)),
  //           ),
  //         ),
  //       ),
  //
  //       SizedBox(height: 12),
  //
  //       _premiumField(
  //         child: SizedBox(
  //           height: 50,
  //           child: RSIText(
  //             hintText: "Password",
  //             valueText: controller.passController.value.text,
  //             controller: controller.passController.value,
  //             borderRadius: 14,
  //             keyboardType: TextInputType.text,
  //             autofocus: false,
  //             inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //             prefixIcon: Icon(Icons.lock, color: Color(0xff10808C)),
  //           ),
  //         ),
  //       ),
  //       SizedBox(height: 12),
  //
  //       _premiumField(
  //         child: SizedBox(
  //           height: 50,
  //           child: RSIText(
  //             hintText: "Confirm Password",
  //             valueText: controller.passwordcontroller.value.text,
  //             controller: controller.passwordcontroller.value,
  //             borderRadius: 14,
  //             keyboardType: TextInputType.text,
  //             autofocus: false,
  //             inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //             prefixIcon: Icon(Icons.check_box, color: Color(0xff10808C)),
  //           ),
  //         ),
  //       ),
  //       SizedBox(height: 18),
  //
  //       // _premiumPrimaryButton(text: "Sign Up", onTap: () {
  //       //
  //       //   controller.isSignup.value=false;
  //       //
  //       // }),
  //
  //       _premiumPrimaryButton(
  //         text: "Sign Up",
  //         onTap: () {
  //           controller.signUpUser();
  //         },
  //       ),
  //
  //       SizedBox(height: 10),
  //       TextButton(
  //         onPressed: () {
  //           controller.userNameController.clear();
  //           controller.emailController.clear();
  //           controller.phoneController.value.clear();
  //           controller.passController.value.clear();
  //           controller.passwordcontroller.value.clear();
  //           controller.isSignup.value = false;
  //         },
  //         child: RSText(
  //           "Back to Login",
  //           style: TStyle.f14_M.styleWith(
  //             color: RSColor.cbtTeal,
  //             fontWeight: FontWeight.w700,
  //             fontFamily: "Montserrat",
  //           ),
  //         ),
  //       ),
  //
  //       SizedBox(height: 10),
  //     ],
  //   );
  // }

  Widget _signupSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Column(
        mainAxisSize:MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center, // Form ko vertical center me rakhne ke liye
        children: [
          const SizedBox(height: 5),

          // 1. Heading
          Center(
            child: RSText(
              "Create Account",
              style: TStyle.f24_R.styleWith(
                color: RSColor.cbtTeal, // Dark Mint/Teal color
                fontWeight: FontWeight.w800,
                fontFamily: "Montserrat",
              ),
            ),
          ),
          const SizedBox(height: 20), // Spacing kam kar di gayi hai overflow rokne ke liye

          // 2. Full Name Field
          _premiumField(
            child: Container(
              height: 48, // 50 ki jagah 48 kiya hai UI balance ke liye
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
              ),
              child: RSIText(
                hintText: "Full Name",
                valueText: controller.userNameController.text,
                controller: controller.userNameController,
                borderRadius: 14,
                keyboardType: TextInputType.text,
                autofocus: false,
                inputFormatters: [LengthLimitingTextInputFormatter(100)],
                prefixIcon: const Icon(
                  Icons.person_outline_rounded,
                  color: RSColor.cbtNewPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // 3. Email Field
          _premiumField(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
              ),
              child: RSIText(
                hintText: "Email",
                valueText: controller.emailController.text,
                controller: controller.emailController,
                borderRadius: 14,
                keyboardType: TextInputType.emailAddress,
                autofocus: false,
                inputFormatters: [LengthLimitingTextInputFormatter(100)],
                prefixIcon: const Icon(
                  Icons.person_outline_rounded,
                  color: RSColor.cbtNewPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // 4. Mobile Number Field
          _premiumField(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
              ),
              child: RSIText(
                hintText: "Mobile Number",
                valueText: controller.phoneController.value.text,
                controller: controller.phoneController.value,
                borderRadius: 14,
                keyboardType: TextInputType.number,
                autofocus: false,
                inputFormatters: [LengthLimitingTextInputFormatter(100)],
                prefixIcon: const Icon(
                  Icons.person_outline_rounded,
                  color: RSColor.cbtNewPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // 5. Password Field
          Obx(
                () => _premiumField(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
                ),
                child: RSIText(
                  hintText: "Password",
                  valueText: controller.passController.value.text,
                  controller: controller.passController.value,
                  borderRadius: 14,
                  keyboardType: TextInputType.visiblePassword,
                  autofocus: false,
                  obscureText: controller.obsecureText.value,
                  inputFormatters: [LengthLimitingTextInputFormatter(100)],
                  prefixIcon: const Icon(
                    Icons.person_outline_rounded,
                    color: RSColor.cbtNewPrimary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // 6. Confirm Password Field
          Obx(
                () => _premiumField(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
                ),
                child: RSIText(
                  hintText: "Confirm Password",
                  valueText: controller.passwordcontroller.value.text,
                  controller: controller.passwordcontroller.value,
                  borderRadius: 14,
                  keyboardType: TextInputType.visiblePassword,
                  autofocus: false,
                  obscureText: controller.obsecureText.value,
                  inputFormatters: [LengthLimitingTextInputFormatter(100)],
                  prefixIcon: const Icon(
                    Icons.lock_outline_rounded,
                    color: RSColor.cbtNewPrimary,
                  ),
                  sufixIcon: InkWell(
                    child: Icon(
                      controller.obsecureText.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Colors.grey.shade400,
                    ),
                    onTap: () {
                      controller.obsecureText.value = !controller.obsecureText.value;
                      controller.update();
                    },
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 7. Sign Up Button
          InkWell(
            onTap: () {
              controller.signUpUser();
            },
            child: MouseRegion(
              onEnter: (_) => controller.isHover.value = true,
              onExit: (_) => controller.isHover.value = false,
              child: Obx(
                    () => AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  height: 48,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: controller.isHover.value
                        ? RSColor.cbtTeal
                        : const Color(0xff0B9B71),
                    boxShadow: [
                      BoxShadow(
                        color: RSColor.cbtNewPrimary.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RSText(
                          "Sign Up",
                          style: TStyle.f16_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Montserrat",
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 8. OR Divider
          Row(
            children: [
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: RSText(
                  "OR",
                  style: TStyle.f12_M.styleWith(color: Colors.grey.shade400),
                ),
              ),
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
            ],
          ),
          const SizedBox(height: 16),

          // 9. Back to Login Button
          InkWell(
            onTap: () {
              controller.userNameController.clear();
              controller.emailController.clear();
              controller.phoneController.value.clear();
              controller.passController.value.clear();
              controller.passwordcontroller.value.clear();
              controller.isSignup.value = false;
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 48,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
                color: Colors.transparent,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.phone_android_outlined, color: RSColor.cbtTeal, size: 20),
                  const SizedBox(width: 8),
                  RSText(
                    "Back to Login",
                    style: TStyle.f14_B.styleWith(
                      color: RSColor.cbtTeal,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Montserrat",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _forgetPasswordSection() {
  //   return Column(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     children: [
  //       // Container(
  //       //   height: 60,
  //       //   width: 60,
  //       //   decoration: BoxDecoration(
  //       //     borderRadius: BorderRadius.circular(20),
  //       //     gradient: LinearGradient(
  //       //       colors: [
  //       //         Color(0xff10808C).withOpacity(0.10),
  //       //         Color(0xff46A765).withOpacity(0.10),
  //       //       ],
  //       //     ),
  //       //   ),
  //       //   child: Icon(
  //       //     Icons.lock_reset_rounded,
  //       //     size: 34,
  //       //     color: Color(0xff10808C),
  //       //   ),
  //       // ),
  //       Center(
  //         child: SizedBox(
  //           height: 140,
  //           width: 140,
  //           child: ClipRect(
  //             child: Image.asset("assets/Images/logo.png", fit: BoxFit.cover),
  //           ),
  //         ),
  //       ),
  //       RSText(
  //         "Reset Password",
  //         style: TStyle.f24_R.styleWith(
  //           color: Color(0xff10808C),
  //           fontWeight: FontWeight.w800,
  //           fontFamily: "Montserrat",
  //         ),
  //       ),
  //       SizedBox(height: 18),
  //
  //       _premiumField(
  //         child: SizedBox(
  //           height: 50,
  //           child: RSIText(
  //             hintText: "Enter Email / Phone",
  //             valueText: controller.userNameController.text,
  //             controller: controller.userNameController,
  //             borderRadius: 14,
  //             keyboardType: TextInputType.text,
  //             autofocus: false,
  //             inputFormatters: [LengthLimitingTextInputFormatter(100)],
  //             prefixIcon: Icon(
  //               Icons.person_outline_rounded,
  //               color: Color(0xff10808C),
  //             ),
  //           ),
  //         ),
  //       ),
  //       SizedBox(height: 18),
  //
  //       _premiumPrimaryButton(
  //         text: "Send Reset Link",
  //         onTap: () {
  //           controller.forgotPassword(
  //             controller.emailController.value.text.trim(),
  //           );
  //         },
  //       ),
  //       SizedBox(height: 10),
  //
  //       TextButton(
  //         onPressed: () {
  //           controller.isForgetPassword.value = false;
  //         },
  //         child: RSText(
  //           "Back to Login",
  //           style: TStyle.f14_M.styleWith(
  //             color: RSColor.cbtTeal,
  //             fontWeight: FontWeight.w700,
  //             fontFamily: "Montserrat",
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  Widget _forgetPasswordSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 10),

          // 1. Heading & Subheading
          Center(
            child: Column(
              children: [
                RSText(
                  "Reset Password",
                  style: TStyle.f24_R.styleWith(
                    color: RSColor.cbtTeal, // Dark Mint/Teal color
                    fontWeight: FontWeight.w800,
                    fontFamily: "Montserrat",
                  ),
                ),
                const SizedBox(height: 6),
                RSText(
                  "Login to continue your preparation",
                  style: TStyle.f14_M.styleWith(
                    color: Colors.grey.shade500,
                    fontFamily: "Montserrat",
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // 2. Email / Phone Field
          _premiumField(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
              ),
              child: RSIText(
                hintText: "Enter Email / Phone",
                valueText: controller.userNameController.text,
                controller: controller.userNameController,
                borderRadius: 14,
                keyboardType: TextInputType.text,
                autofocus: false,
                inputFormatters: [LengthLimitingTextInputFormatter(100)],
                prefixIcon: const Icon(
                  Icons.person_outline_rounded,
                  color: RSColor.cbtNewPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 3. Send Reset OTP Button (Consistent with other screens)
          InkWell(
            onTap: () {
              // Logic wahi rakha hai jo aapne diya tha.
              // (Note: Agar original code me emailController tha, toh make sure wahi field send ho rahi ho,
              // yahan maine field userNameController pe bind ki hai as per your previous code)
              controller.forgotPassword(
                controller.userNameController.text.trim(),
              );
            },
            child: MouseRegion(
              onEnter: (_) => controller.isHover.value = true,
              onExit: (_) => controller.isHover.value = false,
              child: Obx(
                    () => AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  height: 48,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: controller.isHover.value
                        ? RSColor.cbtTeal
                        : const Color(0xff0B9B71), // Mockup green color
                    boxShadow: [
                      BoxShadow(
                        color: RSColor.cbtNewPrimary.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RSText(
                          "Send Reset OTP",
                          style: TStyle.f16_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Montserrat",
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 4. OR Divider
          Row(
            children: [
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: RSText(
                  "OR",
                  style: TStyle.f12_M.styleWith(color: Colors.grey.shade400),
                ),
              ),
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
            ],
          ),
          const SizedBox(height: 24),

          // 5. Back to Login Button (Outlined Design)
          InkWell(
            onTap: () {
              controller.isForgetPassword.value = false;
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 48,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
                color: Colors.transparent,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.phone_android_outlined, color: RSColor.cbtTeal, size: 20),
                  const SizedBox(width: 8),
                  RSText(
                    "Back to Login",
                    style: TStyle.f14_B.styleWith(
                      color: RSColor.cbtTeal,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Montserrat",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _phoneLoginSection() {
  //   return Column(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Center(
  //         child: SizedBox(
  //           height: 140,
  //           width: 140,
  //           child: ClipRect(
  //             child: Image.asset("assets/Images/logo.png", fit: BoxFit.cover),
  //           ),
  //         ),
  //       ),
  //       Center(
  //         child: RSText(
  //           "Aspirant Login",
  //           style: TStyle.f22_R.styleWith(
  //             color: Color(0xff10808C),
  //             fontWeight: FontWeight.w700,
  //             fontFamily: "Montserrat",
  //           ),
  //         ),
  //       ),
  //       SizedBox(height: 20),
  //
  //       RSText(
  //         "Phone Number",
  //         style: TStyle.f14_M.styleWith(
  //           color: Color(0xff10808C),
  //           fontWeight: FontWeight.w700,
  //           fontFamily: "Montserrat",
  //         ),
  //       ),
  //       SizedBox(height: 8),
  //
  //       Obx(
  //         () => _premiumField(
  //           child: SizedBox(
  //             height: 50,
  //             child: RSIText(
  //               hintText: "",
  //               valueText: controller.phoneController.value.text,
  //               controller: controller.phoneController.value,
  //               borderRadius: 14,
  //               keyboardType: TextInputType.number,
  //               autofocus: false,
  //               obscureText: false,
  //               inputFormatters: [
  //                 LengthLimitingTextInputFormatter(10),
  //                 FilteringTextInputFormatter.digitsOnly,
  //               ],
  //               prefixIcon: Center(
  //                 child: Text(
  //                   "+91",
  //                   style: TextStyle(
  //                     color: Color(0xff10808C),
  //                     fontWeight: FontWeight.w700,
  //                     fontFamily: "Montserrat",
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //
  //       SizedBox(height: 14),
  //
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.end,
  //         children: [
  //           InkWell(
  //             onTap: () {
  //               Get.toNamed(Routes.OTP);
  //             },
  //             child: RSText(
  //               "Trouble getting otp ?",
  //               style: TStyle.f14_M.styleWith(
  //                 color: RSColor.error.withOpacity(0.6),
  //                 fontWeight: FontWeight.w700,
  //                 fontFamily: "Montserrat",
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //
  //       SizedBox(height: 18),
  //
  //       _premiumPrimaryButton(
  //         text: "Send OTP",
  //         onTap: () {
  //           controller.loginUserTA();
  //         },
  //       ),
  //
  //       SizedBox(height: 14),
  //
  //       _premiumOutlineButton(
  //         text: "Login with Id and Password",
  //         onTap: () {
  //           controller.isPhoneLogin.value = false;
  //           controller.isOtpView.value = false;
  //         },
  //       ),
  //       SizedBox(height: 50),
  //     ],
  //   );
  // }

  Widget _phoneLoginSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 10),
          Center(
            child: Column(
              children: [
                RSText(
                  "Aspirant Login",
                  style: TStyle.f24_R.styleWith(
                    color: RSColor.cbtTeal, // Dark Mint/Teal color
                    fontWeight: FontWeight.w800,
                    fontFamily: "Montserrat",
                  ),
                ),
                const SizedBox(height: 6),
                RSText(
                  "Login to continue your preparation",
                  style: TStyle.f14_M.styleWith(
                    color: Colors.grey.shade500,
                    fontFamily: "Montserrat",
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // 2. Phone Number Label
          RSText(
            "Phone Number",
            style: TStyle.f14_B.styleWith(
              color: RSColor.cbtTeal,
              fontWeight: FontWeight.w700,
              fontFamily: "Montserrat",
            ),
          ),
          const SizedBox(height: 8),

          // 3. Phone Number Field (Mockup design)
          Obx(
                () => _premiumField(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
                ),
                child: RSIText(
                  hintText: "Enter your Phone Number", // Mockup had 'User ID' by mistake, making it logical here
                  valueText: controller.phoneController.value.text,
                  controller: controller.phoneController.value,
                  borderRadius: 14,
                  keyboardType: TextInputType.number,
                  autofocus: false,
                  obscureText: false,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(10),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  prefixIcon: const Icon(
                    Icons.person_outline_rounded, // Mockup jaisa icon
                    color: RSColor.cbtNewPrimary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // 4. Trouble Getting OTP
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: () {
                Get.toNamed(Routes.OTP); // Yahan check kar lena agar route name same hai
              },
              child: RSText(
                "Trouble Getting OTP",
                style: TStyle.f14_B.styleWith(
                  color: RSColor.cbtTeal, // Red ki jagah Teal kar diya hai mockup ke hisaab se
                  fontWeight: FontWeight.w700,
                  fontFamily: "Montserrat",
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 5. Send OTP Button
          InkWell(
            onTap: () {
              controller.loginUserTA();
            },
            child: MouseRegion(
              onEnter: (_) => controller.isHover.value = true,
              onExit: (_) => controller.isHover.value = false,
              child: Obx(
                    () => AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  height: 48,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: controller.isHover.value
                        ? RSColor.cbtTeal
                        : const Color(0xff0B9B71), // Mockup green color
                    boxShadow: [
                      BoxShadow(
                        color: RSColor.cbtNewPrimary.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RSText(
                          "Send OTP",
                          style: TStyle.f16_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Montserrat",
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 6. OR Divider
          Row(
            children: [
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: RSText(
                  "OR",
                  style: TStyle.f12_M.styleWith(color: Colors.grey.shade400),
                ),
              ),
              Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
            ],
          ),
          const SizedBox(height: 24),

          // 7. Login with Id and Password Button
          InkWell(
            onTap: () {
              controller.isPhoneLogin.value = false;
              controller.isOtpView.value = false;
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 48,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RSColor.cbtNewPrimarySoft, width: 1.5),
                color: Colors.transparent,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.phone_android_outlined, color: RSColor.cbtTeal, size: 20),
                  const SizedBox(width: 8),
                  RSText(
                    "Login with Id and Password",
                    style: TStyle.f14_B.styleWith(
                      color: RSColor.cbtTeal,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Montserrat",
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 8. Sign Up Link (Added from mockup)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RSText(
                "Don't have an account?  ",
                style: TStyle.f14_M.styleWith(
                  color: Colors.grey.shade500,
                  fontFamily: "Montserrat",
                ),
              ),
              InkWell(
                onTap: () {
                  controller.userNameController.clear();
                  controller.emailController.clear();
                  controller.phoneController.value.clear();
                  controller.passController.value.clear();
                  controller.passwordcontroller.value.clear();
                  controller.isSignup.value = true;
                  controller.isPhoneLogin.value = false;
                },
                child: RSText(
                  "Sign Up",
                  style: TStyle.f14_B.styleWith(
                    color: RSColor.cbtTeal,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Montserrat",
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _otpSection({required BuildContext context}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Container(
        //   height: 60,
        //   width: 60,
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(20),
        //     gradient: LinearGradient(
        //       colors: [
        //         Color(0xff10808C).withOpacity(0.10),
        //         Color(0xff46A765).withOpacity(0.10),
        //       ],
        //     ),
        //   ),
        //   child: Icon(
        //     Icons.verified_user_rounded,
        //     size: 34,
        //     color: Color(0xff10808C),
        //   ),
        // ),
        Center(
          child: SizedBox(
            height: 140,
            width: 140,
            child: ClipRect(
              child: Image.asset("assets/Images/logo.png", fit: BoxFit.cover),
            ),
          ),
        ),

        RSText(
          "We just sent an OTP",
          style: TStyle.f20_B.styleWith(
            color: Color(0xff10808C),
            fontFamily: "Montserrat",
          ),
        ),
        SizedBox(height: 8),

        RSText(
          "Enter OTP",
          style: TStyle.f16_M.styleWith(
            color: Color(0xff10808C),
            fontWeight: FontWeight.w600,
            fontFamily: "Montserrat",
          ),
        ),
        SizedBox(height: 18),

        CustomOtpField(
          length: 4,
          clearTrigger: controller.clearOtpField,
          onSubmit: (otp) {
            controller.otpFieldValue = otp;
            controller.otpVerify(context:context);
          },
        ),

        SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                controller.isOtpView.value = false;
                controller.isPhoneLogin.value = true;
              },
              child: RSText(
                "Back",
                style: TStyle.f16_M.styleWith(
                  color: Color(0xffC14B58),
                  fontWeight: FontWeight.w700,
                  fontFamily: "Montserrat",
                ),
              ),
            ),
            Obx(() {
              bool isLast10Sec = controller.resendSeconds.value <= 10;

              return InkWell(
                onTap: controller.canResendOtp.value
                    ? controller.resendOtp
                    : null,
                child: RSText(
                  controller.canResendOtp.value
                      ? "Resend OTP"
                      : "Resend in ${controller.resendSeconds.value}s",
                  style: TStyle.f18_M.styleWith(
                    color: controller.canResendOtp.value
                        ? Color(0xff10808C)
                        : isLast10Sec
                        ? Colors.redAccent.shade200
                        : Color(0xff10808C),
                    fontFamily: "Montserrat",
                  ),
                ),
              );
            }),
          ],
        ),
      ],
    );
  }

  Widget _premiumField({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: RSColor.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xff10808C).withOpacity(0.12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _premiumPrimaryButton({
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Color(0xff10808C), Color(0xff46A765)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x4010808C),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: RSText(
            text,
            style: TStyle.f16_B.styleWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontFamily: "Montserrat",
            ),
          ),
        ),
      ),
    );
  }

  Widget _premiumOutlineButton({
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          border: Border.all(
            color: Color(0xff10808C).withOpacity(0.18),
            width: 1.3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: RSText(
            text,
            style: TStyle.f14_M.styleWith(
              color: Color(0xff10808C),
              fontWeight: FontWeight.w700,
              fontFamily: "Montserrat",
            ),
          ),
        ),
      ),
    );
  }

  Widget otpTextField({required BuildContext context}) {
    return SizedBox(
      height: 55,
      width: 248,
      child: OtpTextField(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        alignment: Alignment.center,
        borderWidth: 1,
        borderColor: Colors.white,
        disabledBorderColor: Colors.white,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        numberOfFields: 4,
        focusedBorderColor: Color(0xff3274AD),
        enabledBorderColor: Color(0XFFB4B4B4),
        fillColor: Colors.white,
        fieldWidth: 54,
        fieldHeight: 50,
        clearText: controller.isClear.value,
        showFieldAsBox: true,
        onCodeChanged: (String code) {
          controller.isClear.value = false;
        },
        onSubmit: (String verificationCode) {
          controller.otpFieldValue = verificationCode;
          controller.otpVerify(context:context);
        },
      ),
    );
  }
}

class CustomOtpField extends StatefulWidget {
  final int length;
  final Function(String) onSubmit;
  final RxBool? clearTrigger;
  final FocusNode? externalFocus;

  CustomOtpField({
    super.key,
    this.length = 4,
    required this.onSubmit,
    this.clearTrigger,
    this.externalFocus,
  });

  @override
  State<CustomOtpField> createState() => _CustomOtpFieldState();
}

class _CustomOtpFieldState extends State<CustomOtpField>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _internalFocusNode = FocusNode();
  late Worker? _clearWorker;
  late AnimationController _cursorController;

  FocusNode get activeFocusNode => widget.externalFocus ?? _internalFocusNode;

  @override
  void initState() {
    super.initState();

    _cursorController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    )..repeat(reverse: true);

    activeFocusNode.addListener(() {
      setState(() {});
    });

    if (widget.clearTrigger != null) {
      _clearWorker = ever(widget.clearTrigger!, (val) {
        if (val == true) {
          _controller.clear();
          setState(() {});
          activeFocusNode.requestFocus();
          widget.clearTrigger!.value = false;
        }
      });
    }
  }

  @override
  void dispose() {
    _clearWorker?.dispose();
    _cursorController.dispose();
    _controller.dispose();
    _internalFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = _controller.text;
    final activeIndex = text.length >= widget.length
        ? widget.length - 1
        : text.length;

    return GestureDetector(
      onTap: () => activeFocusNode.requestFocus(),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Opacity(
            opacity: 0.01,
            child: SizedBox(
              width: 1,
              height: 1,
              child: TextField(
                controller: _controller,
                focusNode: activeFocusNode,
                showCursor: false,
                keyboardType: TextInputType.number,
                maxLength: widget.length,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  counterText: '',
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) {
                  setState(() {});
                  if (value.length == widget.length) {
                    widget.onSubmit(value);
                  }
                },
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(widget.length, (index) {
              final char = index < text.length ? text[index] : '';

              final bool isActive =
                  activeFocusNode.hasFocus &&
                  ((text.isEmpty && index == 0) ||
                      (index == activeIndex && char.isEmpty));

              return Container(
                width: 54,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isActive ? Color(0xff3274AD) : Color(0XFFB4B4B4),
                    width: isActive ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      char,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isActive)
                      AnimatedBuilder(
                        animation: _cursorController,
                        builder: (_, __) => Opacity(
                          opacity: _cursorController.value,
                          child: Container(
                            width: 2,
                            height: 24,
                            color: Color(0xff3274AD),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
