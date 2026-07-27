
import 'package:rank_crackers/Screen/Dashboard/common_page/test_list/test_list_model.dart';

import '../../../../../cbt_api/cbt_api.dart';
import '../../../../../constants/rs_u.dart';
import '../../../../../model/response.dart';
import '../../../../db/cache/preference_handler.dart';

class TestListProvider {

  Future<void> getTestList({
    required int subCategoryId,
    required Function() beforeSend,
    required Function(ApiResponse<List<TestListModel>>) onSuccess,
    required Function(dynamic error) onError,
  }) async {

    String token =
        await prefHandler.getLoginToken() ?? "";
    print("TOKEN => $token");

    CbtRequest(
      url: RSUrls.mockTestList,
      data: {
        "CBT_REQUEST_DATA": {
          "PR_TOKEN": token,
         // "PR_TOKEN":
          //"MmZmMGNlMjUtZDM1YS00YjIxLWE0MDEtN2JkYzZjNWRlM2EyfHdvcmtvYnNlcnZlcnNfbmV3X2RifE5vbmV8MjAyNi0wNi0wOCAxMjo0MToyNi40ODA5MzIrMDU6MzA=",
          "PR_SUB_CATEGORY": subCategoryId,
           //"PR_TEST":1
        }
      },
      isStandredData: false,
    ).postRequest(
      beforeSend: beforeSend,

      onSuccess: (data) {

        List<TestListModel> list = [];

        if (data["STATUS"] == "SUCCESS") {

          for (var item in data["DATA"]) {
            list.add(
              TestListModel.fromJson(item),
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

      onError: onError,
    );
  }
}