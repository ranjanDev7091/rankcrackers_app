

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../subcategory_page/subcategory_controller.dart';
import 'category_controller.dart';

class CategoryBinding extends Bindings {

  @override
  void dependencies() {

    print("CATEGORY BINDING CALLED");

    Get.lazyPut<CategoryController>(
          () => CategoryController(),
    );
    Get.lazyPut<SubCategoryController>(
          () => SubCategoryController(),
    );
  }
}