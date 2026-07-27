import '../../../../model/response.dart';
import 'category_model.dart';
import 'category_provider.dart';

class CategoryRepo {

  final CategoryProvider provider =
  CategoryProvider();

  void getCategory({
    required Function() beforeSend,
    required Function(ApiResponse<List<CategoryModel>>) onSuccess,
    required Function(dynamic error) onError,
  }) {

    provider.getCategory(
      beforeSend: beforeSend,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}