
import '../../cbt_api/cbt_api.dart';
import '../../constants/rs_u.dart';
import '../../model/response.dart';
import '../../model/user_model.dart';
import '../../utils/rs_l_t_s_am.dart';
class RegisterProvider {
  UserModel? userDataResponse;

  void registerUser({
    required UserModel userModel,
    required Function() beforeSend,
    required Function(ApiResponse<UserModel> userModel) onSuccess,
    required Function(dynamic error) onError,
  }) {
    Map<String, dynamic> param = {
      // "PR_COMPANY_CODE": userModel.prOrganization!.prCode ?? "",
      "PR_USERNAME": userModel.prUsername ?? "",
      "PR_PASSWORD": userModel.prPassword ?? "",
      "PR_PIN": "2222",
      "PR_BATTERY": userModel.prBattery ?? "",
      "PR_OS": userModel.prOs ?? "",
      "PR_APP_VERSION": userModel.prAppVersion ?? "",
      "PR_PHONE_BRAND": userModel.prPhoneBrand ?? "",
      "PR_LOCATION": "",
      // "PR_ADDRESS":""
    };

    CbtRequest(url: RSUrls.login, data: param, isStandredData: false)
        .postRequest(
      beforeSend: () => {if (beforeSend != null) beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          try {
            userDataResponse = UserModel.fromJson(data["DATA"]);
          } catch (e) {
            RSLTSAM.reosparkLog("employee parsing error...$e");
          }
        }
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: userDataResponse));
      },
      onError: (error) => {if (onError != null) onError(error)},
    );
  }
  void createUser({
    required String name,
    required String phone,
    required String email,
    required String password,
    required Function() beforeSend,
    required Function(dynamic data) onSuccess,
    required Function(dynamic error) onError,
  }) {

    Map<String, dynamic> param = {
      "PR_NAME":name,
      "PR_PHONE": phone,
      "PR_EMAIL": email,
      "PR_PASSWORD": password,
    };

    CbtRequest(
      url: RSUrls.userCreate,
      data: param,
      isStandredData: false,
    ).postRequest(
      beforeSend: beforeSend,
      onSuccess: (data) {
        onSuccess(data);
      },
      onError: onError,
    );
  }
}
