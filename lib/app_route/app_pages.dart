
import 'package:get/get.dart';
import 'package:rank_crackers/Screen/Dashboard/common_page/mcq_view_page/question_palette_view.dart';
import 'package:rank_crackers/Screen/Dashboard/home_page/binding.dart';
import 'package:rank_crackers/Screen/Dashboard/mock_test/category_page/category_binding.dart';
import 'package:rank_crackers/Screen/Profile/Profile_binding.dart';
import 'package:rank_crackers/Screen/Profile/Profile_view.dart';
import 'package:rank_crackers/Screen/forgot_password/forgot_password_binding.dart';
import 'package:rank_crackers/Screen/forgot_password/forgot_password_view.dart';
import '../Screen/Dashboard/common_page/mcq_view_page/question_palette_bindings.dart';
import '../Screen/Dashboard/common_page/result_page/result_binding.dart';
import '../Screen/Dashboard/common_page/result_page/result_view_page.dart';
import '../Screen/Dashboard/common_page/solution_page/solution_binding.dart';
import '../Screen/Dashboard/common_page/solution_page/solution_view.dart';
import '../Screen/Dashboard/common_page/test_instructions/test_instruction_binding.dart';
import '../Screen/Dashboard/common_page/test_instructions/test_instructions.dart';
import '../Screen/Dashboard/home_page/home_view.dart';
import '../Screen/Dashboard/mock_test/category_page/category_view.dart';
import '../Screen/Dashboard/pyq_test/pyq_binding.dart';
import '../Screen/Dashboard/pyq_test/pyq_mock_view.dart';
import '../Screen/register/register_binding.dart';
import '../Screen/register/register_view.dart';
import '../splash/splash_binding.dart';
import '../splash/splash_view.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
        name: _Paths.SPLASH,
        page: () => SplashView(),
        binding: SplashBinding(),
        transition: Transition.fadeIn),
    GetPage(
        name: _Paths.REGISTER,
        page: () => RegisterView(),
        binding: RegisterBinding(),
        transition: Transition.fadeIn
    ),

    GetPage(
        name: _Paths.FORGETPASSWORD,
        page: () => ForgetPasswordView(),
        binding: ForgetPasswordBinding(),
        transition: Transition.fadeIn
    ),

    GetPage(
        name: _Paths.DASHBOARD,
        page: () => dashboard_view(),
        binding: DashBoardBinding(),
        transition: Transition.fadeIn
    ),
    GetPage(
      name: _Paths.MOCK_TEST,
      page: () => CategoryView(),
      binding: CategoryBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.PYQ,
      page: () => const PYQView(),
      binding: PyqBinding(),
      transition: Transition.rightToLeft,
    ),

    GetPage(
      name: Routes.INSTRUCTION,
      page: () => InstructionView(),
      binding: InstructionBinding(),
      transition: Transition.rightToLeft
    ),

    GetPage(
      name: Routes.QUESTION_PALETTE,
      page: () => QuizViewPage(
        testTitle: '',
        testId: Get.arguments["testId"] ?? 0,
        language: 'English',
        examTitle: '',
        subExamTitle: '',
        subCategoryId:Get.arguments["subCategoryId"],
        examDuration:Get.arguments["examDuration"],

      ),
      binding: QuestionPaletteBinding(),
        transition: Transition.rightToLeft
    ),

    GetPage(
      name: Routes.RESULT_VIEW,
      page: () => ResultView(),
      binding: ResultBinding(),
    ),

    GetPage(
      name: _Paths.SOLUTION_VIEW,
      page: () => SolutionView(),
      binding: SolutionBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.USER_PROFILE,
      page: () => ProfileView(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeft,
    ),

    // GetPage(
    //     name: _Paths.SELECTED_EXAM_VIEW,
    //     page: () => SelectedExamView(parentExam: '', subExam: '', iconPath: '',),
    //     binding: Exam_View_Binding(),
    //     transition: Transition.fadeIn
    // ),
    // GetPage(
    //   name:_Paths.QUESTION_HOME_VIEW,
    //   page:() =>QuizViewPage(testTitle: '', totalQuestions: null!,),
    //   binding:HomeBinding(),
    // ),
    //
    // GetPage(
    //     name: _Paths.HOME_MOBILE,
    //     page: () => BaseScreenView(
    //           activeIndex: 0.obs,
    //         ),
    //     binding: BaseBinding(),
    //     transition: Transition.fadeIn
    // ),
    // GetPage(
    //     name: _Paths.OTP,
    //     page: () => OtpView(),
    //
    //     binding: OtpBinding(),
    //     transition: Transition.fadeIn),
    // GetPage(
    //     name: _Paths.NOTIFICATIONS,
    //     page: () => NotificationsView(),
    //     binding: NotificationBinding(),
    //     transition: Transition.upToDown,
    //     curve: Curves.easeInOut,
    //     transitionDuration: Duration(milliseconds: 600)),
    // GetPage(
    //     name: _Paths.FACEMR,
    //     page: () => FaceMRView(),
    //     binding: FaceMRBinding(),
    //     transition: Transition.upToDown,
    //     curve: Curves.easeInOut,
    //     transitionDuration: Duration(milliseconds: 600)),
    // GetPage(
    //     name: _Paths.WATCH_SCREEN,
    //     page: () => WatchVideoScreen(),
    //     binding: WatchVideoBinding(),
    //     transition: Transition.upToDown,
    //     curve: Curves.easeInOut,
    //     transitionDuration: Duration(milliseconds: 600)),
    // GetPage(
    //     name: _Paths.FLIPBOOK,
    //     page: () => RSFlipView(),
    //     binding: RsFlipBinding(),
    //     transition: Transition.upToDown,
    //     curve: Curves.easeInOut,
    //     transitionDuration: Duration(milliseconds: 600)),
    //
    // GetPage(
    //     name: _Paths.EXAM,
    //     page: () => RSOnlineView(),
    //     binding: RsOnlineBinding(),
    //     transition: Transition.upToDown,
    //     curve: Curves.easeInOut,
    //     transitionDuration: Duration(milliseconds: 600)),




  ];

}
