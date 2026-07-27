
import 'app_preferences.dart';

PreferenceHandler prefHandler = PreferenceHandler._();

class PreferenceHandler with _PrefKeys {
  PreferenceHandler._();

  Future<void> setLoginToken(String companyCode) async {
    await AppPrefrence().setString(_token, companyCode);
  }

  Future<String?> getLoginToken() async {
    return await AppPrefrence().getString(_token);
  }

  //============================================//

  Future<void> setUserId(String userId) async {
    await AppPrefrence().setString(_userId, userId);
  }

  Future<String?> getUserId() async {
    return AppPrefrence().getString(_userId);
  }

  Future<void> setCompanyID(String userId) async {
    await AppPrefrence().setString(_companyID, userId);
  }

  Future<String?> getCompanyID() async {
    return AppPrefrence().getString(_companyID);
  }






  //============================================//

  Future<void> setUserName(String userId) async {
    await AppPrefrence().setString(_userName, userId);
  }

  Future<String?> getUserName() async {
    return AppPrefrence().getString(_userName);
  }



  Future<void> setLoginPin(String langId) async {
    await AppPrefrence().setString(_login_pincode, langId);
  }

  Future<String?> getLoginPin() async {
    return AppPrefrence().getString(_login_pincode);
  }

  Future<void> setCompanyName(String companyName) async {
    await AppPrefrence().setString(_companyName, companyName);
  }

  Future<String?> getCompanyName() async {
    return AppPrefrence().getString(_companyName);
  }

  Future<void> setEmployeeCode(String empCode) async {
    await AppPrefrence().setString(_empCode, empCode);
  }


  //=====================================================
  Future<void> setMobile(String langId) async {
    await AppPrefrence().setString(_userMobile, langId);
  }

  Future<String?> getMobile() async {
    return AppPrefrence().getString(_userMobile);
  }

  //=====================================================
  Future<void> setUserImage(String langId) async {
    await AppPrefrence().setString(_userImg, langId);
  }

  Future<String?> getUserImage() async {
    return AppPrefrence().getString(_userImg);
  }


  Future<void> setTrackingDistance(String distanceTracking) async {
    await AppPrefrence().setString(_distanceTracking, distanceTracking);
  }

  Future<String?> getTrackingDistance() async {
    return AppPrefrence().getString(_distanceTracking);
  }

  Future<void> setNotificationCompany(String notificationCompany) async {
    await AppPrefrence()
        .setString(_notificationComanyName, notificationCompany);
  }

  Future<String?> getNotificationCompany() async {
    return AppPrefrence().getString(_notificationComanyName);
  }

  Future<void> setCompanyLogo(String companyLogo) async {
    await AppPrefrence().setString(_companyLogo, companyLogo);
  }

  Future<String?> getCompanyLogo() async {
    return AppPrefrence().getString(_companyLogo);
  }

  Future<void> setNotificationMessage(String notificationMessage) async {
    await AppPrefrence().setString(_companyLogo, notificationMessage);
  }

  Future<String?> getNotificationMessage() async {
    return AppPrefrence().getString(_notificationMessage);
  }

  Future<void> setDistanceTrackingMeter(String distanceTrackingMeter) async {
    await AppPrefrence()
        .setString(_distanceTrackingMeter, distanceTrackingMeter);
  }

  Future<String?> getDistanceTrackingMeter() async {
    return AppPrefrence().getString(_distanceTrackingMeter);
  }

  Future<void> setISCheckInYN(String distanceTrackingMeter) async {
    await AppPrefrence().setString(_isCheckInYN, distanceTrackingMeter);
  }

  Future<String?> getISCheckInYN() async {
    return AppPrefrence().getString(_isCheckInYN);
  }

  Future<void> setISCheckOutYN(String distanceTrackingMeter) async {
    await AppPrefrence().setString(_isCheckOutYN, distanceTrackingMeter);
  }

  Future<String?> getISCheckOutYN() async {
    return AppPrefrence().getString(_isCheckOutYN);
  }

  Future<void> setLogIn(bool isDownloaded) async {
    await AppPrefrence().setBoolean(_isLogin, isDownloaded);
  }

  Future<bool> isLogIn() async {
    return AppPrefrence().getBoolean(_isLogin);
  }

  //----FCM TOKEN --------------------------------------------------------------
  Future<void> setFCMToken(String fcmToken) async {
    await AppPrefrence().setString(_fcmToken, fcmToken);
  }

  Future<String?> getFCMToken() async {
    return await AppPrefrence().getString(_fcmToken);
  }

  //----IOS APN TOKEN --------------------------------------------------------------
  Future<void> setIosAPNToken(String apnToken) async {
    await AppPrefrence().setString(_apnToken, apnToken);
  }

  Future<String?> getIosAPNToken() async {
    return await AppPrefrence().getString(_apnToken);
  }

  void logout() {
    setLogIn(false);
  }

  Future<void> clearPref() async {
    await AppPrefrence().clearPreference();
  }



  Future<void> setVideoRecord(bool svr) async {
    await AppPrefrence().setBoolean(_is_video_record, svr);
  }

  Future<bool?> getVideoRecord() async {
    return await AppPrefrence().getBoolean(_is_video_record);
  }


  Future<void> setFaceMatched(bool svr) async {
    await AppPrefrence().setBoolean(_is_face_match, svr);
  }

  Future<bool?> getFaceMatched() async {
    return await AppPrefrence().getBoolean(_is_face_match);
  }


  Future<void> setFaceATTMatched(bool svr) async {
    await AppPrefrence().setBoolean(_is_face_att_match, svr);
  }

  Future<bool?> getFaceATTMatched() async {
    return await AppPrefrence().getBoolean(_is_face_att_match);
  }


  Future<void> setSetResultShow(bool svr) async {
    await AppPrefrence().setBoolean(_is_result_show, svr);
  }

  Future<bool?> getSetResultShow() async {
    return await AppPrefrence().getBoolean(_is_result_show);
  }


  Future<void> setLiveVideo(bool svr) async {
    await AppPrefrence().setBoolean(_is_live_video, svr);
  }

  Future<bool?> getLiveVideo() async {
    return await AppPrefrence().getBoolean(_is_live_video);
  }

  Future<void> setCaptureDuration(int svr) async {
    await AppPrefrence().setInt(_duration_capture, svr);
  }

  Future<int?> getCaptureDuration() async {
    return await AppPrefrence().getInt(_duration_capture);
  }


  Future<void> setDocumentVerification(bool svr) async {
    await AppPrefrence().setBoolean(_isDocumentVeryfy, svr);
  }

  Future<bool?> getDocumentVerification() async {
    return await AppPrefrence().getBoolean(_isDocumentVeryfy);
  }
}

mixin _PrefKeys {
  // __();


  String get _isLogin => '_isLogin_';


  String get _userId => '_userId';

  String get _companyID => '_company_id_';

  String get _userName => '_userName';


  String get _login_pincode => 'login_pin';

  String get _empCode => 'emp_code';

  String get _companyName => 'comapny_name';

  String get _distanceTracking => '_distanceTracking_';

  String get _notificationComanyName => '_notificationComanyName_';

  String get _companyLogo => '_companyLogo_';

  String get _notificationMessage => '_notificationMessage_';

  String get _distanceTrackingMeter => '_distanceTrackingMeter_';

  String get _isCheckInYN => '_isCheckInYN_';

  String get _isCheckOutYN => '_isCheckOutYN_';


  String get _userMobile => '_userMobile';


  String get _userImg => '_userImg';

  String get _token => '_companyCode';


  String get _fcmToken => '_fcmToken_';

  String get _apnToken => '_apnToken_';
  //master control

String get _is_video_record =>"_is_video_record_";
String get _is_face_match =>"_is_face_match_";
String get _is_face_att_match =>"_is_face_att_match_";
String get _is_result_show =>"_is_result_show_";
String get _is_live_video =>"_is_live_video_";
String get _duration_capture =>"_duration_capture_";
String get _isDocumentVeryfy =>"_duration_capture_";
}
