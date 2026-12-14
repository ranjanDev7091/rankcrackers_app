
import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_ticket_provider_mixin.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get_utils/src/platform/platform.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rank_crackers/Screen/register/register_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app_route/app_pages.dart';
import '../../auth_repo/login_repo.dart';
import '../../constants/rs_m_c_uc.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/user_model.dart';
import '../../services/notifications.dart';
import '../../services/server_key.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../utils/rs_m.dart';
import '../../utils/rs_s_s.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';


class RegisterController extends GetxController
    with GetSingleTickerProviderStateMixin {
  RxBool isLoading = false.obs;
  RxBool isBackLogin = false.obs;
  TextEditingController companyCodeController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  Rx<TextEditingController> passController = TextEditingController().obs;
  Rx<TextEditingController> phoneController = TextEditingController().obs;
  TextEditingController pinController = TextEditingController();
  TextEditingController rePinController = TextEditingController();
  RxBool obsecureText = true.obs;
  RxBool isPhoneLogin = false.obs;
  RxBool isClear = true.obs;
  RxBool isOtpView = false.obs;
  late AnimationController controller;
  late Animation<double> animation;
  var animationValue = 0.0.obs;
  // Rx<TextEditingController> emailcontroller = TextEditingController().obs;
  Rx<TextEditingController> passwordcontroller = TextEditingController().obs;
  RxBool isHover = false.obs;
  RxBool isForgetPassword = false.obs;
  RxBool isSignup = false.obs;
  Rx<TextEditingController> inputController = TextEditingController().obs;

  ///////////////////////////// Added By Arif ////////////////////////
  RxInt resendSeconds = 30.obs;
  RxBool canResendOtp = false.obs;
  Timer? _resendTimer;
  RxBool clearOtpField = false.obs;
  RxBool isOtpVerifying = false.obs;
  late String otpFieldValue;
  ///////////////////////////// Added By Arif ////////////////////////



  final List<String> image = [
    'assets/icons/banner1.png',
    'assets/icons/banner4.png',
    'assets/icons/banner2.png',
    'assets/icons/nanner4.jpg'
  ];
  var currentPage = 0.obs;

  @override
  void onInit() async {
    // super.onInit();

    // Initialize the AnimationController
    controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true); // Repeat the animation forward and backward

    // Define the animation (Tween)
    animation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    // Update the animation value using the controller
    animation.addListener(() {
      animationValue.value = animation.value; // Update the observable value
    });

    if (await prefHandler.isLogIn()) {
      if (ReoSparkSize.getWeb() || GetPlatform.isWindows) {
        // Get.toNamed(Routes.HOME_ADMIN);
        Get.toNamed(Routes.DASHBOARD);
        // Get.to(() => CbtDynamicFormView());
        // Get.toNamed(Routes.WEBSITE);
      } else {
        // Get.toNamed(Routes.WEBSITE);
        // Get.toNamed(Routes.HOME_MOBILE);
        Get.toNamed(Routes.DASHBOARD);
        // Get.toNamed(Routes.HOME_ADMIN);
        // Get.to(() => CbtDynamicFormView());
      }
    }
    super.onInit();
  }

  List<Rx<Offset>> characterPositions = [];
  List<RxDouble> characterOpacity = [];

  // Initialize random positions and opacity for each character
  void initializePositionsAndOpacity(int charCount, Size screenSize) {
    final random = Random();
    characterPositions = List.generate(charCount, (_) {
      return Offset(
        random.nextDouble() * screenSize.width,
        random.nextDouble() * screenSize.height,
      ).obs;
    });

    characterOpacity = List.generate(charCount, (_) => 0.0.obs);
  }


  // Animate each character's position and fade-in effect with delay
  void animateCharacters(List<Offset> finalPositions) async {
    for (int i = 0; i < characterPositions.length; i++) {
      // Add a delay between animations of each character
      await Future.delayed(Duration(milliseconds: 100));

      // Update position and opacity (0 -> 1)
      characterPositions[i].value = finalPositions[i];
      characterOpacity[i].value = 1.0;
    }
  }

  // sumit edited

  //
  // @override
  // void onInit() {
  //   super.onInit();
  //
  //   // Initialize the AnimationController
  //   controller = AnimationController(
  //     duration: Duration(seconds: 2),
  //     vsync: this,
  //   )..repeat(reverse: true); // Repeat the animation forward and backward
  //
  //   // Define the animation (Tween)
  //   animation = Tween<double>(begin: 0, end: 10).animate(
  //     CurvedAnimation(
  //       parent: controller,
  //       curve: Curves.easeInOut,
  //     ),
  //   );
  //
  //   // Update the animation value using the controller
  //   animation.addListener(() {
  //     animationValue.value = animation.value; // Update the observable value
  //   });
  // }

  @override
  void onClose() {
    _resendTimer?.cancel();
    controller.dispose();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
  }



  Future<void> login({required BuildContext context}) async {
    if (userNameController.text.isEmpty) {
      RSLTSAM.showSnack(
          title: "Alert!!",
          message: "Please Enter User Id",
          contentType:ContentType.failure);
      // errorMessage("Please Enter User Id");
      return;
    }
    if (passController.value.text.isEmpty) {
      RSLTSAM.showSnack(
          title: "Alert!!",
          message: "Please Enter Password",
          contentType: ContentType.failure);

      // errorMessage("Please Enter Password");
      return;
    }

    UserModel _u = UserModel(
        prUsername: userNameController.value.text.toString(),
        prPassword: passController.value.text.toString());

    isLoading.value = true;

    Get.dialog(Center(
        child: Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child:
            SizedBox(height: 40, width: 40, child: CircularProgressIndicator()),
      ),
    )));

    try {
      if (await MethodUtils.isInternetPresent()) {
        // if (GetPlatform.isIOS || GetPlatform.isAndroid) {
        //   final List<Permission> _permissions = <Permission>[
        //     Permission.camera,
        //     Permission.location,
        //   ];
        //
        //   final _permissionResp = await _permissions.request();
        //
        //   int _deniedPermissionCount = await _getDeniedCount(_permissionResp);
        //
        //   if (_deniedPermissionCount > 0) {
        //     showPermission(RSMessage.permissionDenied);
        //     return;
        //   }
        // }

        NotificationService notificationService = NotificationService();
        notificationService.requestPermission();
        notificationService.initLocalNotification(context);
        notificationService.initFirebase(context);
        notificationService.setupInteractMessage(context);
        notificationService.getToken();
        getServerKey.getServerKeyToken();

        RegisterProvider().registerUser(
          userModel: _u,
          beforeSend: () {},
          onSuccess: (apiResponse) async {
            if (apiResponse!.isSuccess) {
              try {
                await prefHandler
                    .setUserId(apiResponse.resObject!.prUserId!.toString());
                await prefHandler.setUserName(apiResponse.resObject!.prName!);
                await prefHandler
                    .setUserImage(apiResponse.resObject!.prProfileImage ?? "");
                await prefHandler.setMobile(apiResponse.resObject!.prPhone!);
                await prefHandler.setLoginPin(apiResponse.resObject!.prPin!);
                await prefHandler.setCompanyName(
                    apiResponse.resObject!.prOrganization?.prName ?? "");
                await prefHandler.setCompanyID(
                    apiResponse.resObject!.prOrganization?.prName.toString() ??
                        "");
                await prefHandler
                    .setEmployeeCode(apiResponse.resObject!.prCode!);
                await prefHandler
                    .setLoginToken(apiResponse.resObject!.prToken!);

                final SharedPreferences pref =
                    await SharedPreferences.getInstance();

                await pref.setString("tok", apiResponse.resObject!.prToken ?? "");

                if (ReoSparkSize.getWeb()) {
                  await prefHandler.setLogIn(true);
                  Get.toNamed(Routes.DASHBOARD);
                } else {
                  await prefHandler.setLogIn(true);
                  // Get.toNamed(Routes.HOME_MOBILE);
                  Get.toNamed(Routes.DASHBOARD);
                }
              } catch (e) {
                Get.back();
                RSLTSAM.showSnack(
                    title: "Alert!!",
                    message: e.toString(),
                    contentType: ContentType.warning);
              }
            } else {
              // errorMessage(apiResponse.errorCause);
              Get.back();
              RSLTSAM.showSnack(
                  title: "Alert!!",
                  message: apiResponse.errorCause,
                  contentType: ContentType.warning);
            }
            isLoading.value = false;
            update();
          },
          onError: (error) {
            Get.back();
            isLoading.value = false;
            RSLTSAM.showSnack(
                title: "Alert!!",
                message: error.toString(),
                contentType: ContentType.failure);

            update();
          },
        );
      } else {
        isLoading.value = false;
        Get.back();
        RSLTSAM.showSnack(
            title: "Alert!!",
            message: RSMessage.getNoInternetMsg,
            contentType: ContentType.failure);
      }
    } catch (e) {
      Get.back();
      isLoading.value = false;
      RSLTSAM.showSnack(
          title: "Error",
          message: "Error because : ${e.toString()}",
          contentType: ContentType.warning);
    }
  }

  Future<void> loginUser() async {
    if (userNameController.text.isEmpty) {
      RSLTSAM.showSnack(
          title: "Error",
          message: "Please Enter User Id",
          contentType: ContentType.failure
      );

      return;
    }
    if (passController.value.text.isEmpty) {
      RSLTSAM.showSnack(
          title: "Error",
          message: "Please Enter Password",
          contentType: ContentType.failure);
      return;
    }

    UserModel _u = UserModel(prOrganization: PrOrganization(prId: 0, prName: ""));

    isLoading.value = true;
    try {
      if (await MethodUtils.isInternetPresent()) {
        if (GetPlatform.isIOS || GetPlatform.isAndroid) {
          final List<Permission> _permissions = <Permission>[
            Permission.camera,
            Permission.location,
          ];

           final _permissionResp = await _permissions.request();
           int _deniedPermissionCount = await _getDeniedCount(_permissionResp);


          if (_deniedPermissionCount > 0) {
            showPermission(RSMessage.permissionDenied);
            return;
          }
        }

        LoginUserRepo().loginUser(
          userModel: _u,
          beforeSend: () {},
          onSuccess: (userModel) {},
          onError: (error) => print(error),
        );
      } else {
        RSLTSAM.showSnack(
            title: "Alert!!",
            message: RSMessage.getNoInternetMsg,
            contentType: ContentType.failure);
        // errorMessage(AppMessages.getNoInternetMsg);
      }
      isLoading.value = false;
    } catch (e) {
      RSLTSAM.showSnack(
          title: "Error",
          message: "Error because : ${e.toString()}",
          contentType: ContentType.warning);
    }
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  navigateRegister() {
    Get.toNamed(Routes.REGISTER);
  }

  navigatePinScreen() {
    Get.toNamed(Routes.PIN);
  }

  int _getDeniedCount(Map<Permission, PermissionStatus> _permissionResp) {
    int _deniedPermissionCount = 0;
    _permissionResp.forEach((key, value) {
      if (!value.isGranted) {
        _deniedPermissionCount = _deniedPermissionCount + 1;
        return;
      }
    });
    return _deniedPermissionCount;
  }

  // for responsiveness
  var layout = ResponsiveLayout.sm.obs;


  void updateLayout(double width) {
    if (width <= 576) {
      layout.value = ResponsiveLayout.sm;
    } else if (width <= 768) {
      layout.value = ResponsiveLayout.md;
    } else if (width <= 992) {
      layout.value = ResponsiveLayout.lg;
    } else {
      layout.value = ResponsiveLayout.xl;
    }
  }

  showPermission(String message) {
    RSLTSAM.showPresenceAlert(
      title: "Permission Error",
      message: message,
      confirmText: "Go To Setting",
      onCancel: () => Get.back(),
      onConfirm: () async {
        Get.back();
        openAppSettings();
      },
    );
  }


  errorMessage(String message) {
    RSLTSAM.showPresenceAlert(
      title: "Alert",
      confirmText: "Re-Enter",
      cancelText: "Cancel",
      message: message,
      onCancel: () {
        Get.back();
        isPhoneLogin.value = true;
        isOtpView.value = false;
      },
      onConfirm: () async {
        Get.back();
        otpFieldValue = "";
        isClear.value = true;
      },
    );
  }

  ////////////////////////////////////////////////// Added By Arif ///////////////////////////////


  Future<void> otpVerify({required BuildContext context}) async {
    if (isOtpVerifying.value) return;
    isOtpVerifying.value = true;

    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    LoginUserRepo().verifiedOtp(
      userModel: UserModel(
        prPhone: phoneController.value.text,
        prPassword: otpFieldValue,
      ),
      beforeSend: () {

      },
      onSuccess: (apiResponse) async {
        if (Get.isDialogOpen == true) Get.back();
        isOtpVerifying.value = false;

        if (apiResponse.isSuccess) {
          NotificationService notificationService = NotificationService();
          final token = apiResponse.resObject?.prToken ?? "";
          notificationService.requestPermission();
          notificationService.initLocalNotification(context);
          notificationService.initFirebase(context);
          notificationService.setupInteractMessage(context);
          notificationService.getToken();
          getServerKey.getServerKeyToken();
          if (token.isEmpty) {
            RSLTSAM.showSnack(
              title: "Error",
              message: "Token missing in response",
              contentType: ContentType.failure,
            );
            return;
          }
          await prefHandler.setLoginToken(token);
          await prefHandler.setLogIn(true);


          final pref = await SharedPreferences.getInstance();
          await pref.setString("tok", token);

          Get.offAllNamed(Routes.DASHBOARD);
        } else {
          RSLTSAM.showSnack(
            title: "Invalid OTP",
            message: "Please enter correct OTP",
            contentType: ContentType.failure,
          );
          clearOtpField.value = true;
        }

        isLoading.value = false;
      },
      onError: (error) {
        if (Get.isDialogOpen == true) Get.back();

        isOtpVerifying.value = false;
        isLoading.value = false;
        clearOtpField.value = true;

        RSLTSAM.showSnack(
          title: "Error",
          message: error.toString(),
          contentType: ContentType.failure,
        );
      },
    );
  }

  Future<void> loginUserTA() async {
    if (phoneController.value.text.isEmpty) {
      RSLTSAM.showSnack(
          title: "Alert!!",
          message: "Please Enter Phone number",
          contentType: ContentType.failure);
      // errorMessage("Please Enter Phone numner");
      return;
    }

    isLoading.value = true;

    Get.dialog(Container(
        color: Colors.black.withOpacity(.5),
        child: Center(
            child: Card(
                color: Colors.white,
                child: SizedBox(
                    height: 30,
                    width: 30,
                    child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(
                            color: Colors.teal, strokeWidth: 2)))))));

    if (await MethodUtils.isInternetPresent()) {
      LoginUserRepo().loginUser(
          userModel: UserModel(prPhone: phoneController.value.text),
          beforeSend: () {},
          onSuccess: (apiResponse) async {
            Get.back();
            if (apiResponse.isSuccess) {
              isOtpView.value = true;
              isPhoneLogin.value = false;
              startResendTimer(30);
            } else {
              RSLTSAM.showSnack(
                  title: "Alert!!",
                  message: apiResponse.errorCause,
                  contentType: ContentType.failure
              );
              errorMessage(apiResponse.errorCause);
            }
            isLoading.value = false;
          },
          onError: (error) {
            print(error);
            Get.back();
            errorMessage(error.toString());
            isLoading.value = false;
          });
      final List<Permission> _permissions = <Permission>[
        Permission.camera,
        Permission.notification,
      ];
    }
    else {
      Get.back();
      isLoading.value = false;
      Get.defaultDialog(
          backgroundColor: Colors.white,
          radius: 8,
          titleStyle: TextStyle(fontSize: 0),
          titlePadding: EdgeInsets.zero,
          contentPadding: EdgeInsets.zero,
          content: Container(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                    padding: EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                        color: Color(0xff3274AD),
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RSText("No Internet Connection",
                            style: TStyle.f14_R.styleWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold))
                      ],
                    )),
                SizedBox(height: 8),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: RSText(
                        "There is no internet connection please check for login.",
                        style: TStyle.f14_R
                            .styleWith(fontWeight: FontWeight.bold))),
                SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextButton(
                      onPressed: () {
                        Get.back();
                        loginUserTA();
                      },
                      style: ButtonStyle(
                          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8))),
                          foregroundColor:
                              const WidgetStatePropertyAll(Colors.white),
                          backgroundColor:
                              const WidgetStatePropertyAll(Color(0xff3274AD))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [Text("Retry")],
                      )),
                )
              ],
            ),
          ));
    }
  }

  void resendOtp() {
    if (!canResendOtp.value) return;

    isLoading.value = true;

    LoginUserRepo().loginUser(
      userModel: UserModel(prPhone: phoneController.value.text),
      beforeSend: () {},
      onSuccess: (apiResponse) async {
        if (apiResponse.isSuccess) {
          isLoading.value = false;
          RSLTSAM.showSnack(
            title: "OTP Sent",
            message: "A new OTP has been sent to your mobile number",
            contentType: ContentType.success,
          );
          startResendTimer(30);
        } else {
          isLoading.value = false;
          errorMessage(apiResponse.errorCause);
        }
      },
      onError: (error) {
        isLoading.value = false;
        errorMessage(error.toString());
      },
    );
  }

  Future<void> signUpUser() async {

    if (phoneController.value.text.isEmpty) {
      RSLTSAM.showSnack(
        title: "Alert!!",
        message: "Please Enter Mobile Number",
        contentType: ContentType.failure,
      );
      return;
    }

    if (emailController.text.isEmpty) {
      RSLTSAM.showSnack(
        title: "Alert!!",
        message: "Please Enter Email",
        contentType: ContentType.failure,
      );
      return;
    }

    if (passController.value.text.isEmpty) {
      RSLTSAM.showSnack(
        title: "Alert!!",
        message: "Please Enter Password",
        contentType: ContentType.failure,
      );
      return;
    }

    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );

    RegisterProvider().createUser(
      name: userNameController.value.text,
      phone: phoneController.value.text,
      email: emailController.text,
      password: passController.value.text,

      beforeSend: () {},

      onSuccess: (data) {

        if (Get.isDialogOpen == true) {
          Get.back();
        }

        RSLTSAM.showSnack(
          title: "Success",
          message: data["MESSAGE"] ?? "Registration Successful",
          contentType: ContentType.success,
        );
        userNameController.clear();
        emailController.clear();
        phoneController.value.clear();
        passController.value.clear();
        passwordcontroller.value.clear();
        isSignup.value = false;
      },

      onError: (error) {

        if (Get.isDialogOpen == true) {
          Get.back();
        }

        RSLTSAM.showSnack(
          title: "Error",
          message: error.toString(),
          contentType: ContentType.failure,
        );
      },
    );
  }


  //////////////////// FORGOT PASSWORD ////////////////////

  Future<void> forgotPassword(String value) async {
    if (value.trim().isEmpty) {
      RSLTSAM.showSnack(
        title: "Alert!!",
        message: "Please Enter Phone Number",
        contentType: ContentType.failure,
      );
      return;
    }

    isLoading.value = true;

    Get.dialog(
      Container(
        color: Colors.black.withOpacity(.5),
        child: const Center(
          child: Card(
            color: Colors.white,
            child: SizedBox(
              height: 40,
              width: 40,
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(
                  color: Colors.teal,
                  strokeWidth: 2,
                ),
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );

    try {
      if (await MethodUtils.isInternetPresent()) {
        LoginUserRepo().forgotPassword(
          userModel: UserModel(
            // prEmail: value.trim(),
            prPhone:value.trim()
          ),
          beforeSend: () {},
          onSuccess: (data) {
            if (Get.isDialogOpen == true) Get.back();
            isLoading.value = false;

            if (data["STATUS"] == "SUCCESS") {
              RSLTSAM.showSnack(
                title: "Success",
                message: data["MESSAGE"] ?? "Password reset request sent successfully",
                contentType: ContentType.success,
              );

              Get.back();
            } else {
              RSLTSAM.showSnack(
                title: "Alert!!",
                message: data["MESSAGE"] ?? "Something went wrong",
                contentType: ContentType.failure,
              );
            }
          },
          onError: (error) {
            if (Get.isDialogOpen == true) Get.back();
            isLoading.value = false;

            RSLTSAM.showSnack(
              title: "Error",
              message: error.toString(),
              contentType: ContentType.failure,
            );
          },
        );
      } else {
        if (Get.isDialogOpen == true) Get.back();
        isLoading.value = false;

        RSLTSAM.showSnack(
          title: "Alert!!",
          message: RSMessage.getNoInternetMsg,
          contentType: ContentType.failure,
        );
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();
      isLoading.value = false;

      RSLTSAM.showSnack(
        title: "Error",
        message: e.toString(),
        contentType: ContentType.failure,
      );
    }
  }

  void startResendTimer([int seconds = 30]) {
    _resendTimer?.cancel();
    resendSeconds.value = seconds;
    canResendOtp.value = false;

    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value <= 1) {
        timer.cancel();
        resendSeconds.value = 0;
        canResendOtp.value = true;
      } else {
        resendSeconds.value--;
      }
    });
  }

////////////////////////////////////////////////// Added By Arif ///////////////////////////////
}

enum ResponsiveLayout {
  sm, // Up to 576px
  md, // From 577px to 768px
  lg, // From 769px to 992px
  xl // Above 992px
}
