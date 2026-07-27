import 'package:get/get.dart';

import 'result_model.dart';
import 'result_provider.dart';

class ResultController extends GetxController {
  final ResultProvider provider = ResultProvider();

  RxBool isLoading = false.obs;

  Rxn<ResultModel> result = Rxn<ResultModel>();

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;

    getResult(
      token: args["token"],
      testId: args["testId"],
    );
  }

  void getResult({
    required String token,
    required int testId,
  }) {
    isLoading.value = true;

    provider.getResult(
      token: token,
      testId: testId,

      onSuccess: (data) {
        result.value = data;
        isLoading.value = false;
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