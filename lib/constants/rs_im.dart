import 'package:flutter/material.dart';

abstract class RSIMethod {
  static String imageExt(String path) => "assets/images/$path";

  static String imageExtI(String path) => "assets/icons/$path";

  static String menuExt(String path) => "assets/cbt_icons/$path";

  static String get cbtLogo => imageExtI("logo_txt.png");

  static String get reoLogo => "assets/website/reo_logo.png";

  static String get digigyan => menuExt("digi_gyan.png");

  static String get mobileViewAppLogo => "assets/icons/logo_txt.png";

  static String get bg_bg => menuExt("bg_bg.png");

  static String get web => menuExt("web.png");

  static String get help => menuExt("help.png");

  static String get see_all => menuExt("see_all.png");

  static String get cbtLogos => imageExt("logo_dc.png");

  static String get cbtLogoSingle => imageExt("ic_logo.png");

  static String get cbtLogin => imageExt("login.jpg");

  static String get qr => imageExt("qr.jpeg");

  static String get backgroungImage => imageExt("form-bg.png");

  static String get register => imageExt("register.png");

  static String get recommend => imageExt("recommend-icon.png");

  static String get splash => imageExt("splash.png");

  static String get netWorth => imageExt("money.png");

  static String get doctor => imageExt("doctors.png");

  static String get user => imageExt("users.png");

  static String get product => imageExt("product.png");

  static String get drawer => imageExt("appDarwer.png");

  static String get happy => imageExt("happy.png");

  static String get sad => imageExt("sad.png");

  static String get userImage => imageExt("userImage.jpg");

  static String get userImageIc => imageExt("user_ic.png");

  static String get loaderIcon => imageExt("codebright_loader.gif");
  // static String get loaderIcon => imageExt("loder_cbt.gif");
  // static String get loaderIcon => imageExt("v5logo.jpg");
  // static String get loaderIcon => imageExt("v5_progress.gif");
  // static String get loaderIcon => imageExt("v5l.gif");

  static String get uploadDownload => imageExt("downlod_upload.png");

  static String get background_lines => imageExt("bg-lines.svg");

  static String get bitcoin => imageExt("bitcoin.png");

  static String get facebook => imageExt("facebook.png");

  static String get dribble => imageExt("dribble.png");

  static String get messenger => imageExt("messenger.png");

  static String get figma => imageExt("figma.png");

  static String get sketch => imageExt("sketch.png");

  static String get apple => imageExt("apple.png");

  static String get spotify => imageExt("spotify.png");

  static String get jira => imageExt("jira.png");

  static String get gitlab => imageExt("gitlab.png");

  static String get intercom => imageExt("intercom.png");

  static String get safari => imageExt("safari.png");

  static String get slack => imageExt("slack.png");

  static String get calendar => imageExt("calendar.png");

  static String get cart => imageExt("cart.png");

  static String get products => imageExt("products.png");

  static String get chat => imageExt("chat.png");

  static String get dashboard => imageExt("dashboard.png");

  static String get file => imageExt("file.png");

  static String get user1 => imageExt("user1.jpg");

  static String get user2 => imageExt("user2.jpg");

  static String get user3 => imageExt("user3.jpg");

  static String get user4 => imageExt("user4.jpg");

  static String get emptyImg => imageExt("failed_error.png");

  static String get dayplan => menuExt("dwr_plan.png");

  static String get visit_call => menuExt("visit_call.png");

  static String get expense => menuExt("expense.png");

  static String get summary => menuExt("summary.png");

  static String get dwrsubmit => menuExt("submit_dwr.png");

  static String get company => menuExt("company.png");

  static String get employee => menuExt("employee_add.png");

  static String get department => menuExt("department.png");

  static String get designation => menuExt("designation.png");

  static String get menuss => menuExt("menu.png");

  static String get submenu => menuExt("submit_dwr.png");

  static String get control => menuExt("controls.png");

  static String get all => menuExt("all.png");

  static String get hold => menuExt("hold.png");

  static String get pending => menuExt("pending.png");

  static String get ringing => menuExt("ringing.png");

  static String get fresh => menuExt("fresh.png");

  static String get local => menuExt("local.png");

  static String get permission => menuExt("permission.png");

  static String get presentation => menuExt("presentation.png");

  static String get profile => menuExt("profile.png");

  static String get setting => menuExt("setting.png");

  static String get skill => menuExt("skill.png");

  static String get about_us => menuExt("about_us.png");

  static String get assets_assign => menuExt("assets_assign.png");

  static String get banner => menuExt("banner.png");

  static String get change_password => menuExt("change_password.png");

  static String get contact_us => menuExt("contact_us.png");

  static String get course => menuExt("course.png");

  static String get extenstion1 => menuExt("extenstion1.png");

  static String get heder => menuExt("heder.png");

  static String get job_category => menuExt("job_category.png");

  static String get job_post => menuExt("job_post.png");

  static String get our_product => menuExt("our_product.png");

  static String get our_service => menuExt("our_service.png");

  static String get assets => menuExt("assets.png");

  static String get customer => menuExt("customer.png");

  static String get event => menuExt("event.png");

  static String get extenstion => menuExt("extenstion.png");

  static String get headquarter => menuExt("headquarter.png");

  static String get holiday => menuExt("holiday.png");

  static String get page => menuExt("page.png");

  static String get email => menuExt("sent.png");

  static String get page_control => menuExt("page_control.png");

  static String get route => menuExt("route.png");

  static String get click => menuExt("click_img.gif");

  static const String defaultIDoctorImagePath =
      "https://image.freepik.com/free-vector/doctor-icon-avatar-white_136162-58.jpg";

  static String wNoImageURL =
      "https://www.samsung.com/etc/designs/smg/global/imgs/support/cont/NO_IMG_600x600.png";

  static String wServerBaseImagePath =
      "http://www.test.codebright.com/uploads/";

  static String wServerImagePath({String? fileName}) =>
      wServerBaseImagePath + fileName!;

  static get ic_companyCode => Icons.qr_code;

  static IconData get ic_userId => Icons.person;

  static IconData get ic_password => Icons.lock;

  static IconData get ic_pin => Icons.lock_open_rounded;

  static IconData get ic_search => Icons.search;

  static IconData get ic_alertNone => Icons.notifications_none;

  static IconData get ic_alert => Icons.notifications;

  static IconData get ic_home => Icons.home_filled;

  static IconData get ic_updates => Icons.analytics_outlined;

  static IconData get ic_dashboard => Icons.app_registration;

  static IconData get ic_arrowDown => Icons.keyboard_arrow_down_rounded;

  static IconData get ic_locationMap => Icons.location_on_outlined;

  static IconData get ic_pendingTasks => Icons.all_inbox_outlined;

  static IconData get ic_gridCount2 => Icons.grid_view;

  static IconData get ic_gridCount3 => Icons.grid_on;

  static IconData get ic_add => Icons.add;

  static IconData get ic_refresh => Icons.refresh;

  static IconData get ic_edit => Icons.edit;

  static IconData get ic_delete => Icons.delete;

  static IconData get ic_filter => Icons.tune_sharp;

  // static String imageByMenuFun(MenuModel menu,{int index=777}) {
  //   /* if(index==0){
  //     return see_all1;
  //   }else*/ if (menu.prMenuCode == SubMenuCode.dwrPlanCode) {
  //     return dayplan;
  //   } else if (menu.prMenuCode == SubMenuCode.visitCode) {
  //     return visit_call;
  //   } else if (menu.prMenuCode == SubMenuCode.expenseCode) {
  //     return expense;
  //   } else if (menu.prMenuCode == SubMenuCode.visitSubmitCode) {
  //     return dwrsubmit;
  //   } else if (menu.prMenuCode == SubMenuCode.cbtSummaryCode) {
  //     return summary;
  //   } else if (menu.prMenuCode == SubMenuCode.companyCode) {
  //     return company;
  //   } else if (menu.prMenuCode == SubMenuCode.employeeCode) {
  //     return employee;
  //   } else if (menu.prMenuCode == SubMenuCode.departmentCode) {
  //     return department;
  //   } else if (menu.prMenuCode == SubMenuCode.designationCode) {
  //     return designation;
  //   } else if (menu.prMenuCode == SubMenuCode.menuCode) {
  //     return menuss;
  //   } else if (menu.prMenuCode == SubMenuCode.submenuCode) {
  //     return submenu;
  //   } else if (menu.prMenuCode == SubMenuCode.controlCode) {
  //     return control;
  //   } else if (menu.prMenuCode == SubMenuCode.headQtr) {
  //     return headquarter;
  //   } else if (menu.prMenuCode == SubMenuCode.customerCode) {
  //     return customer;
  //   } else if (menu.prMenuCode == SubMenuCode.routeCode) {
  //     return route;
  //   } else if (menu.prMenuCode == SubMenuCode.eventCode) {
  //     return event;
  //   } else if (menu.prMenuCode == SubMenuCode.holydayCode) {
  //     return holiday;
  //   } else if (menu.prMenuCode == SubMenuCode.expenseCode) {
  //     return extenstion;
  //   } else if (menu.prMenuCode == SubMenuCode.assetsCode) {
  //     return assets;
  //   } else if (menu.prMenuCode == SubMenuCode.page) {
  //     return page;
  //   } else if (menu.prMenuCode == SubMenuCode.pageControl) {
  //     return page_control;
  //   } else if (menu.prMenuCode == SubMenuCode.ticketRaise) {
  //     return page_control;
  //   } else if (menu.prMenuCode == SubMenuCode.mailCode) {
  //     return email;
  //   } else if (menu.prMenuCode == SubMenuCode.freshCode) {
  //     return fresh;
  //   } else if (menu.prMenuCode == SubMenuCode.allCode) {
  //     return all;
  //   } else if (menu.prMenuCode == SubMenuCode.pendingCode) {
  //     return pending;
  //   } else if (menu.prMenuCode == SubMenuCode.callBackCode) {
  //     return holiday;
  //   } else if (menu.prMenuCode == SubMenuCode.holdCode) {
  //     return hold;
  //   } else if (menu.prMenuCode == SubMenuCode.localCode) {
  //     return local;
  //   } else if (menu.prMenuCode == SubMenuCode.ringingCode) {
  //     return ringing;
  //   } else if (menu.prMenuCode == SubMenuCode.productCode) {
  //     return our_product;
  //   } else if (menu.prMenuCode == SubMenuCode.categoryCode) {
  //     return job_category;
  //   } else {
  //     return expense;
  //   }
  // }
}

class SubMenuCode {
  //CBT_TRANSACTON
  static String get saleOrderCode => 'CBT_T_SORD';

  // CBT_MASTER
  static String get departmentCode => 'CBT_DEPARTMENT';

  static String get designationCode => 'CBT_DESIGNATION';

  static String get companyCode => 'CBT_ORG_TYPE';

  static String get employeeCode => 'CBT_USER';

  static String get customerCode => 'CBT_CUSTOMER';

  static String get routeCode => 'CBT_ROUTE';

  static String get menuCode => 'CBT_MENU';

  static String get mpageControlCode => 'CBT_M_PAGE_CONTROL';

  static String get mPageCode => 'CBT_M_PAGE';

  static String get headQtr => 'CBT_HEADQUARTER';

  static String get pageControl => 'CBT_M_PAGE_CONTROL';

  static String get ticketRaise => 'CBT_TICKET_RAISE';

  static String get page => 'CBT_M_PAGE';

  static String get assetsCode => 'CBT_M_ASSETS';

  static String get assetsAssignCode => 'CBT_ASSETS_ASSIGN';

  static String get extensionCode => 'CBT_M_EXTENSION';

  // CBT_SALES
  static String get freshCode => 'CBT_S_FRESH';

  static String get allCode => 'CBT_S_ALL';

  static String get pendingCode => 'CBT_S_PENDING';

  static String get callBackCode => 'CBT_S_CALL_BACK';

  static String get holdCode => 'CBT_S_HOLD';

  static String get localCode => 'CBT_S_LOCAL';

  static String get ringingCode => 'CBT_S_RINGING';

  static String get approvedCode => 'CBT_S_APPROVED';

  static String get verifyCode => 'CBT_S_VERIFIED';

  static String get unVeryFyCode => 'CBT_S_UN_VERIFIED';

  static String get dispatchCode => 'CBT_S__DISPATCH';

  static String get rtoCode => 'CBT_S_RTO';

  static String get holydayCode => 'CBT_M_HOLIDAY';

  static String get eventCode => 'CBT_M_EVENT';

  static String get controlCode => 'CBT_CONTACT_DATA';

  static String get submenuCode => 'CBT_SUBMENU';

  static String get categoryCode => 'CBT_M_CATEGORY';

  static String get productCode => 'CBT_M_PRODUCT';

  static String get wherehouseCode => 'CBT_M_WAREHOUSE';

  static String get stockCode => 'CBT_M_WAREHOUSE_STOCK';

  static String get profileCode => 'CBT_M_PROFILE';

  static String get cbtSummaryCode => 'CBT_SUMMARY';

  static String get changePasswordCode => 'CBT_M_CHANGE_PASSWORD';

  static String get uiControlsCode => 'CBT_M_UI_CONTROL';

  static String get headCode => 'CBT_HEAD';

  static String get salaryCode => 'CBT_SALARY_STRUCTURE';

  static String get campaginCode => 'CBT_CAMPAIGN';

  static String get meetingCode => 'CBT_MEETING_CREATE';

  static String get dropDownCode => 'CBT_DROPDOWN';

  static String get mailCode => 'CBT_MAIL';

  static String get cbtBrand => 'CBT_BRAND';

  static String get leaveMasterCode => "CBT_LEAVE_MASTER";

  static String get presentationCode => "CBT_PERSENTATION";

  static String get checkIN => "CBT_CHECK_IN";

  static String get cbtHotel => "CBT_HOTEL_BOOKING";

  static String get cbtFlight => "CBT_FLIGHT_BOOKING";

  static String get cbtDynamicForm => "CBT_DYNAMIC_FORM";

  static String get checkOUT => "CBT_CHECK_OUT";

  static String get attdenceReq => "CBT_ATTENDANCE_REQUEST";

  static String get leaveReq => "CBT_LEAVE_REQUEST";

  static String get dwrPlanCode => "CBT_DWR_PLAN";

  static String get visitCode => "CBT_VISIT";

  static String get visitSubmitCode => "CBT_DWR_SUBMIT";

  static String get expenseCode => "CBT_EXPENSE";

  static String get visitTrackCode => "CBT_VISITOR_TRACK";

  static String get doctorCode => "CBT_DOCTOR_VISIT";
}