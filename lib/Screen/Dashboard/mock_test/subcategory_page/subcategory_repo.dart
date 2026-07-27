import '../../../../model/response.dart';
import 'subcategory_model.dart';
import 'subcategory_provider.dart';

class SubCategoryRepo {

  final SubCategoryProvider provider =
  SubCategoryProvider();

  void getSubCategory({
    required int categoryId,
    required Function() beforeSend,
    required Function(
        ApiResponse<List<SubCategoryModel>>
        ) onSuccess,
    required Function(dynamic error) onError,
  }) {

    provider.getSubCategory(
      categoryId: categoryId,
      beforeSend: beforeSend,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}