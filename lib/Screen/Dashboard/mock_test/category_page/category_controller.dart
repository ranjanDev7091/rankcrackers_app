
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import 'category_model.dart';
import 'category_repo.dart';

class CategoryController extends GetxController {

  final CategoryRepo repo =
  CategoryRepo();

  RxBool isLoading = false.obs;

  RxList<CategoryModel> mockTestCategory =
      <CategoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getCategory();
    });
  }

  void getCategory() {

    isLoading.value = true;

    mockTestCategory.clear();

    repo.getCategory(

      beforeSend: () {},

      onSuccess: (response) {

        isLoading.value = false;

        if (response.isSuccess == true) {

          mockTestCategory.assignAll(
            response.resObject ?? [],
          );

          print(
            "CATEGORY LENGTH => ${mockTestCategory.length}",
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