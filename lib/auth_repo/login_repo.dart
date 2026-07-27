
import '../../cbt_api/cbt_api.dart';
import '../../model/response.dart';
import '../constants/rs_u.dart';
import '../model/user_model.dart';

class LoginUserRepo {

  UserModel? userDataResponse;

  Future<void> loginUser({
    required UserModel userModel,
    required Function() beforeSend,
    required Function(ApiResponse<UserModel> userModel) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    Map<String, dynamic> param = {
      "PR_PHONE_NO": userModel.prPhone ?? "",
    };

    CbtRequest(url:RSUrls.sendOtp /*"https://dss-apis.codebright.in/auth-api/send-otp"*/, data: param, isStandredData: false)
        .postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          onSuccess(ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data["MESSAGE"],
              resObject:null));
        } else{
          onSuccess(ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data["MESSAGE"],
              resObject:null));
        }
      },
      onError: (error) => {
        onError(error)
      },
    );
  }


  void forgotPassword({
    required UserModel userModel,
    required Function() beforeSend,
    required Function(dynamic response) onSuccess,
    required Function(dynamic error) onError,
  }) {
    Map<String, dynamic> param = {
      // "PR_EMAIL": userModel.prEmail ?? "",
      "PR_PHONE": userModel.prPhone ?? "",
    };

    CbtRequest(
      url: RSUrls.forgetPassword,
      data: param,
      isStandredData: false,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(data);
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> verifiedOtp({
    required UserModel userModel,
    required Function() beforeSend,
    required Function(ApiResponse<UserModel> userModel) onSuccess,
    required Function(dynamic error) onError,
  }) async
  {
    Map<String, dynamic> param = {
      "PR_PHONE_NO": userModel.prPhone ?? "",
      "PR_OTP": int.parse(userModel.prPassword!)
    };

    CbtRequest(url:RSUrls.verifyOtp /*"https://dss-apis.codebright.in/auth-api/login-with-otp"*/, data: param, isStandredData: false,)
        .postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          try {
            userDataResponse = UserModel.fromJson(data["DATA"]);
          } catch (e) {
            print(e);
          }
        }
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: userDataResponse));
      },
      onError: (error) => {onError(error)},
    );
  }



}
