
import 'package:rank_crackers/Screen/Profile/profile_model.dart';

import '../../cbt_api/cbt_api.dart';
import '../../db/cache/preference_handler.dart';

class ProfileProvider {
  static const String getProfileUrl =
      "https://test-apis.workobservers.com/master-api/user-profile";

  static const String editProfileUrl =
      "https://test-apis.workobservers.com/master-api/edit-profile";

  void getProfile({
    required Function(ProfileModel profile) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    final token = await prefHandler.getLoginToken();

    CbtRequest(
      url: getProfileUrl,
      data: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token,
        }
      },
      isStandredData: false,
    ).postRequest(
      beforeSend: () {},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          onSuccess(ProfileModel.fromJson(data["DATA"] ?? {}));
        } else {
          onError(data["MESSAGE"] ?? "Profile not found");
        }
      },
      onError: onError,
    );
  }

  void editProfile({
    required String name,
    required String gender,
    required String qualification,
    required String profileImg,
    required String city,
    required Function(String message) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    final token = await prefHandler.getLoginToken();

    CbtRequest(
      url: editProfileUrl,
      data: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token,
          "PR_NAME": name,
          "PR_GENDER": gender,
          "PR_QUALIFICATION": qualification,
          "PR_PROFILE_IMG": profileImg,
          "PR_CITY": city,
        }
      },
      isStandredData: false,
    ).postRequest(
      beforeSend: () {},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          onSuccess(data["MESSAGE"] ?? "Profile updated successfully");
        } else {
          onError(data["MESSAGE"] ?? "Profile update failed");
        }
      },
      onError: onError,
    );
  }
}