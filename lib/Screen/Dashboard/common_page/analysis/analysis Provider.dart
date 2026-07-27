import '../../../../../cbt_api/cbt_api.dart';
import '../../../../../constants/rs_u.dart';
import '../../../../../model/response.dart';
import '../../../../db/cache/preference_handler.dart';
import 'analysis_model.dart';

class TestAnalysisProvider {

  Future<void> getTestAnalysis({

    required Function() beforeSend,
    required Function(ApiResponse<TestAnalysisModel>) onSuccess,
    required Function(dynamic error) onError,

  }) async {

    String token = await prefHandler.getLoginToken() ?? "";

    print("TOKEN => $token");

    CbtRequest(
      url: RSUrls.testAnalysis,
      data: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token,
          //"PR_TEST_ID":1
        }
      },
      isStandredData: false,
    ).postRequest(

      beforeSend: beforeSend,

      onSuccess: (data) {

        TestAnalysisModel model =
        TestAnalysisModel.fromJson(data);

        onSuccess(
          ApiResponse(
            isSuccess: data["STATUS"] == "SUCCESS",
            errorCause: data["MESSAGE"],
            resObject: model,
          ),
        );
      },

      onError: onError,
    );
  }
}