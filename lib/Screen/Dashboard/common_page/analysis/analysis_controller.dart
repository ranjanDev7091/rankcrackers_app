import 'package:get/get.dart';

import 'analysis Provider.dart';
import 'analysis_model.dart';

class TestAnalysisController extends GetxController {

  final provider = TestAnalysisProvider();

  RxBool isLoading = false.obs;

  Rx<TestAnalysisModel?> analysis =
  Rx<TestAnalysisModel?>(null);

  @override
  void onInit() {
    super.onInit();

    getAnalysis();
  }

  Future<void> getAnalysis() async {

    provider.getTestAnalysis(

      beforeSend: () {

        isLoading.value = true;

      },

      onSuccess: (response) {

        isLoading.value = false;

        if(response.isSuccess){

          analysis.value = response.resObject;

        }

      },

      onError: (error){

        isLoading.value = false;

        print(error);

      },

    );

  }

}