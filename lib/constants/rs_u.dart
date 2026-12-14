abstract class RSUrls {
  static String cbtBaseUrl(String cbtApi) =>
      // "http://gig-apis.codebright.in/$cbtApi";
      // "https://apis.codebright.in/$cbtApi";
      "https://test-apis.workobservers.com/$cbtApi";

  // "https://new-apis.workobservers.com/$cbtApi";
  // "http://127.0.0.1:8000/$cbtApi";

  // "https://apis.tlmate.com/$cbtApi";

  // "https://apis.workobservers.com/$cbtApi";

  // "http://127.0.0.1:8000/$cbtApi";

  static String cbtDynamicUrl(String cbtApi) =>
      // "http://127.0.0.1:8000/$cbtApi";
      // "https://apis.codebright.in/$cbtApi";
      "https://test-apis.workobservers.com/$cbtApi";

  // "https://new-apis.workobservers.com/$cbtApi";
  // "https://apis.tlmate.com/$cbtApi";
  //     "https://apis.tlmate.com/$cbtApi";
  // "https://apis.workobservers.com/$cbtApi";

  //
  // "http://127.0.0.1:8000/$cbtApi";

  static String baseUrl(String endPoint) => cbtBaseUrl("api/$endPoint");

  static String baseUrl1(String endPoint) => cbtBaseUrl("outer/$endPoint");

  static String base_url_web(String endPoint) => cbtBaseUrl(endPoint);

  static String base_url_web1(String endPoint) => cbtBaseUrl(endPoint);

  static String base_url_web_form(
    String endPoint, {
    String employeeID = "",
    String formID = "",
  }) => formID.isEmpty && employeeID.isEmpty
      ? cbtBaseUrl("form/$endPoint")
      : formID.isEmpty
      ? cbtBaseUrl("$endPoint/$employeeID")
      : cbtBaseUrl("$endPoint$employeeID/$formID");

  static String get login => base_url_web("master-api/user-login");

  //static String get login => base_url_web("user-login");

  static String get fileUpload => base_url_web("common-api/file-data-upload");

  static String get profilelist =>
      base_url_web("master-api/user-profile-detail");

  static String get profilelistSave =>
      base_url_web("master-api/user-profile-update");

  static String get menu_list => base_url_web("master-api/user-menu-list");

  static String get dash_list => base_url_web("dashboard-api/dashboard-data");

  static String get dash_list1 =>
      base_url_web("dashboard-api/lms-training-data");

  static String get menuListData => base_url_web("common-api/menu-list");

  static String get sendOtp => cbtBaseUrl("master-api/login-with-otp");

  //static String get sendOtp => cbtBaseUrl("login-with-otp");

  static String get verifyOtp => cbtBaseUrl("master-api/login-with-otp");

  static String get getProfile => cbtBaseUrl("master-api/user-profile");

  static String get editProfile => cbtBaseUrl("master-api/edit-profile");

  //static String get verifyOtp => cbtBaseUrl("login-with-otp");
  // static String get sendOtp => cbtBaseUrl("master-api/send-otp-to-email");

  static String get forgetPassword => cbtBaseUrl("master-api/forget-password");

  static String get submitTestList =>
      cbtBaseUrl("exam-api/save-test-attempt-data");

  static String get masterControl => cbtBaseUrl("master-api/master-control");

  static String get checkTrainingCON =>
      cbtBaseUrl("training-api/check-training-completed-or-not");

  static String get documentVeryfy =>
      cbtBaseUrl("master-api/check-employee-document");

  static String outlate_tagging = cbtBaseUrl("master-api/check-outlet-tagging");
  // static String userProfile = cbtBaseUrl("master-api/user-profile");
  // static String editProfile = cbtBaseUrl("master-api/edit-profile");
  static String userCreate = cbtBaseUrl("rank-crackers-api/mobile-user-create");
  static String mockTestCategory = cbtBaseUrl(
    "rank-crackers-api/mobile-category-list",
  );
  static String mockTestSubCategory = cbtBaseUrl(
    "rank-crackers-api/mobile-subcategory-list",
  );
  static String mockTestList = cbtBaseUrl("rank-crackers-api/mobile-test-list");
  static String questionList = cbtBaseUrl(
    "rank-crackers-api/mobile-question-list",
  );
  static String saveAnswerMcq = cbtBaseUrl(
    "rank-crackers-api/mobile-save-test-attempt",
  );
  static String testResult = cbtBaseUrl("rank-crackers-api/mobile-test-result");
  static String testAnalysis = cbtBaseUrl(
    "rank-crackers-api/mobile-test-analysis",
  );
  static String get shortVideoTypeList => cbtBaseUrl("master-api/short-video-type-list");
  static String get shortVideoList => cbtBaseUrl("master-api/short-video-list");
}
