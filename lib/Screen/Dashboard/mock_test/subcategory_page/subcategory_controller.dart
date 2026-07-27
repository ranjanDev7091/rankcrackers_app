import 'dart:async';

import 'package:get/get.dart';
import 'package:rank_crackers/Screen/Dashboard/mock_test/subcategory_page/subcategory_model.dart';
import 'package:rank_crackers/Screen/Dashboard/mock_test/subcategory_page/subcategory_repo.dart';

class SubCategoryController extends GetxController {
  final SubCategoryRepo repo = SubCategoryRepo();

  RxBool isLoading = false.obs;

  RxList<SubCategoryModel> mockTestSubCategory = <SubCategoryModel>[].obs;

  Future<void> getSubCategory(int categoryId) async {
    final completer = Completer<void>();

    mockTestSubCategory.clear();

    repo.getSubCategory(
      categoryId: categoryId,

      beforeSend: () {
        isLoading.value = true;
      },

      onSuccess: (response) {
        isLoading.value = false;

        if (response.isSuccess == true) {
          mockTestSubCategory.value = response.resObject ?? [];
        }

        if (!completer.isCompleted) {
          completer.complete();
        }
      },

      onError: (error) {
        isLoading.value = false;

        Get.snackbar(
          "Error",
          error.toString(),
        );

        if (!completer.isCompleted) {
          completer.complete();
        }
      },
    );

    return completer.future;
  }

  Future<void> refreshData(int categoryId) async {
    await getSubCategory(categoryId);
  }
}