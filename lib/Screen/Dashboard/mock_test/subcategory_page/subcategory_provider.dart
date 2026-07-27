import '../../../../cbt_api/cbt_api.dart';
import '../../../../constants/rs_u.dart';
import '../../../../db/cache/preference_handler.dart';
import '../../../../model/response.dart';
import 'subcategory_model.dart';

class SubCategoryProvider {

  Future<void> getSubCategory({
    required int categoryId,
    required Function() beforeSend,
    required Function(
        ApiResponse<List<SubCategoryModel>>
        ) onSuccess,
    required Function(dynamic error) onError,
  }) async {

    String token =
        await prefHandler.getLoginToken() ?? "";
    print("TOKEN => $token");

    CbtRequest(
      url: RSUrls.mockTestSubCategory,
      data: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token,
         // "PR_TOKEN":"MmZmMGNlMjUtZDM1YS00YjIxLWE0MDEtN2JkYzZjNWRlM2EyfHdvcmtvYnNlcnZlcnNfbmV3X2RifE5vbmV8MjAyNi0wNi0wOCAxMjo0MToyNi40ODA5MzIrMDU6MzA=",
          "PR_CATEGORY": categoryId,
        }
      },
      isStandredData: false,
    ).postRequest(

      beforeSend: beforeSend,

      onSuccess: (data) {

        print("SUBCATEGORY RESPONSE => $data");

        List<SubCategoryModel> list = [];

        if (data["STATUS"] == "SUCCESS") {

          for (var item in data["DATA"]) {

            list.add(
              SubCategoryModel.fromJson(item),
            );
          }
        }

        onSuccess(
          ApiResponse(
            isSuccess:
            data["STATUS"] == "SUCCESS",
            errorCause: data["MESSAGE"],
            resObject: list,
          ),
        );
      },

      onError: (err) {

        print("SUBCATEGORY ERROR => $err");

        onError(err);
      },
    );
  }
}