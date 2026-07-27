import '../../../../cbt_api/cbt_api.dart';
import '../../../../constants/rs_u.dart';
import '../../../../db/cache/preference_handler.dart';
import '../../../../model/response.dart';
import 'category_model.dart';

class CategoryProvider {

  Future<void> getCategory({
    required Function() beforeSend,
    required Function(ApiResponse<List<CategoryModel>>) onSuccess,
    required Function(dynamic error) onError,
  }) async {

    String token =
        await prefHandler.getLoginToken() ?? "";

    CbtRequest(
      url: RSUrls.mockTestCategory,
      data: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token,
        }
      },
      isStandredData: false,
    ).postRequest(

      beforeSend: beforeSend,


      onSuccess: (data) {

        List<CategoryModel> list = [];

        if (data["STATUS"] == "SUCCESS") {

          for (var item in data["DATA"]) {

            list.add(
              CategoryModel.fromJson(item),
            );
          }
        }


        onSuccess(
          ApiResponse(
            isSuccess: data["STATUS"] == "SUCCESS",
            errorCause: data["MESSAGE"],
            resObject: list,
          ),
        );
      },

      onError: (err) {

        onError(err);
      },
    );
  }
}