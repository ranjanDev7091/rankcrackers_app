
import 'package:get/get.dart';
import 'package:rank_crackers/Screen/Dashboard/common_page/mcq_view_page/question_palette_view.dart';
import 'package:rank_crackers/Screen/Dashboard/home_page/binding.dart';
import 'package:rank_crackers/Screen/Dashboard/mock_test/category_page/category_binding.dart';
import 'package:rank_crackers/Screen/Dashboard/olympiad/olympiad_home_page/olympiad_home_binding.dart';
import 'package:rank_crackers/Screen/Dashboard/olympiad/olympiad_result_page/olympiad_result_binding.dart';
import 'package:rank_crackers/Screen/Dashboard/olympiad/olympiad_result_page/olympiad_result_view.dart';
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
import '../Screen/Dashboard/olympiad/olympaid_details_page/olympiad_detail_binding.dart';
import '../Screen/Dashboard/olympiad/olympaid_details_page/olympiad_detail_view.dart';
import '../Screen/Dashboard/olympiad/olympiad_home_page/olympiad_home_view.dart';
import '../Screen/Dashboard/olympiad/olympiad_instructions/olympiad_instructions_binding.dart';
import '../Screen/Dashboard/olympiad/olympiad_instructions/olympiad_instructions_view.dart';
import '../Screen/Dashboard/olympiad/olympiad_quiz/olympiad_quiz_binding.dart';
import '../Screen/Dashboard/olympiad/olympiad_quiz/olympiad_quiz_view.dart';
import '../Screen/Dashboard/olympiad/olympiad_registered_details/olympiad_registered_details_binding.dart';
import '../Screen/Dashboard/olympiad/olympiad_registered_details/olympiad_registered_details_view.dart';
import '../Screen/Dashboard/olympiad/olympiad_registration_page/olympiad_participation_binding.dart';
import '../Screen/Dashboard/olympiad/olympiad_registration_page/olympiad_participation_view.dart';
import '../Screen/Dashboard/olympiad/olympiad_review_page/olympiad_review_binding.dart';
import '../Screen/Dashboard/olympiad/olympiad_review_page/olympiad_review_view.dart';
import '../Screen/Dashboard/olympiad/registration_success_page/olympiad_success_binding.dart';
import '../Screen/Dashboard/olympiad/registration_success_page/olympiad_success_view.dart';
import '../Screen/Dashboard/pyq_test/pyq_binding.dart';
import '../Screen/Dashboard/pyq_test/pyq_mock_view.dart';
import '../Screen/Dashboard/short_video/short_video_binding.dart';
import '../Screen/Dashboard/short_video/short_video_view.dart';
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

    // GetPage(
    //   name: Routes.QUESTION_PALETTE,
    //   page: () => QuizViewPage(
    //     testTitle: '',
    //     testId: Get.arguments["testId"] ?? 0,
    //     language: 'English',
    //     examTitle: '',
    //     subExamTitle: '',
    //     subCategoryId:Get.arguments["subCategoryId"],
    //     examDuration:Get.arguments["examDuration"],
    //
    //   ),
    //     transition: Transition.rightToLeft
    // ),

    GetPage(
      name: Routes.QUESTION_PALETTE,
      page: () {
        final args = Get.arguments ?? {};

        return QuizViewPage(
          testTitle: args["testTitle"] ?? '',
          testId: args["testId"] ?? 0,
          language: args["language"] ?? 'English',
          examTitle: args["examTitle"] ?? '',
          subExamTitle: args["subExamTitle"] ?? '',
          subCategoryId: args["subCategoryId"] ?? 0,
          examDuration: args["examDuration"] ?? '30',
        );
      },
      binding: QuestionPaletteBinding(),
      transition: Transition.rightToLeft,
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
    GetPage(
      name: Routes.OLYMPIAD,
      page: () => OlympiadView(),
      binding: OlympiadBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.OLYMPIAD_DETAILS,
      page: () => const OlympiadDetailView(),
      binding: OlympiadDetailBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.OLYMPIAD_PARTICIPATION,
      page: () => const OlympiadParticipationView(),
      binding: OlympiadParticipationBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.OLYMPIAD_SUCCESS,
      page: () => const OlympiadSuccessView(),
      binding: OlympiadSuccessBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.OLYMPIAD_REGISTERED_DETAILS,
      page: () => const OlympiadRegisteredDetailsView(),
      binding: OlympiadRegisteredDetailsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.OLYMPIAD_INSTRUCTIONS,
      page: () => const OlympiadInstructionsView(),
      binding: OlympiadInstructionsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.OLYMPIAD_QUIZ,
      page: () => const OlympiadQuizView(),
      binding: OlympiadQuizBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
        name: Routes.OLYMPIAD_RESULT,
        page: () => const OlympiadResultView(),
      binding: OlympiadResultBinding(),
      transition: Transition.fadeIn
    ),
    GetPage(
      name: Routes.OLYMPIAD_REVIEW,
      page: () => const OlympiadReviewView(),
      binding: OlympiadReviewBinding(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: Routes.SHORT_VIDEO,
      page: () => const ShortVideoScreen(),
      binding: ShortVideoBinding(),
      transition: Transition.fadeIn,
    ),
  ];

}
