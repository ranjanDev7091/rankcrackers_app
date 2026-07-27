
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:rank_crackers/Screen/Dashboard/pyq_test/pyq_controller.dart';

import '../mock_test/category_page/category_controller.dart';
import '../mock_test/subcategory_page/subcategory_controller.dart';

class PyqBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PyqController>(
          () => PyqController(),
    );

    Get.lazyPut<CategoryController>(
          () => CategoryController(),
    );

    Get.lazyPut<SubCategoryController>(
          () => SubCategoryController(),
    );
  }
}