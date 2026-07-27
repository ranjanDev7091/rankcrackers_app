import 'package:get/get.dart';
import 'package:rank_crackers/Screen/Dashboard/common_page/test_list/test_list_model.dart';
import 'package:rank_crackers/Screen/Dashboard/common_page/test_list/test_list_repo.dart';

class TestListController extends GetxController {

  final TestListRepo repo = TestListRepo();

  RxBool isLoading = false.obs;

  RxList<TestListModel> testList = <TestListModel>[].obs;


  void getTestList(int subCategoryId) {

    isLoading.value = true;

    testList.clear();

    repo.getTestList(

      subCategoryId: subCategoryId,

      beforeSend: () {},

      onSuccess: (response) {

        isLoading.value = false;

        if (response.isSuccess == true) {

          testList.assignAll(
            response.resObject ?? [],
          );

        }

      },

      onError: (error) {

        isLoading.value = false;

        Get.snackbar(
          "Error",
          error.toString(),
        );

      },

    );

  }

}