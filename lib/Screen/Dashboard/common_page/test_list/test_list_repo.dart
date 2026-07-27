

import 'package:rank_crackers/Screen/Dashboard/common_page/test_list/test_list_model.dart';
import 'package:rank_crackers/Screen/Dashboard/common_page/test_list/test_list_provider.dart';

import '../../../../../model/response.dart';

class TestListRepo {

  final TestListProvider provider =
  TestListProvider();

  void getTestList({
    required int subCategoryId,
    required Function() beforeSend,
    required Function(ApiResponse<List<TestListModel>>) onSuccess,
    required Function(dynamic error) onError,
  }) {

    provider.getTestList(
      subCategoryId: subCategoryId,
      beforeSend: beforeSend,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}