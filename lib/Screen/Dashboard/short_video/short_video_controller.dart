
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:rank_crackers/Screen/Dashboard/short_video/short_video_model.dart';

import '../../../cbt_api/cbt_api.dart';
import '../../../constants/rs_u.dart';
import '../../../db/cache/preference_handler.dart';
import '../../../utils/rs_l_t_s_am.dart';

class ShortVideoController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList<ShortVideoModel> videos = <ShortVideoModel>[].obs;

  final RxBool isCategoryLoading = false.obs;
  final RxList<ShortVideoTypeModel> categories = <ShortVideoTypeModel>[].obs;
  final Rx<ShortVideoTypeModel?> selectedCategory = Rx<ShortVideoTypeModel?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchShortVideos();
  }
  Future<void> fetchCategories() async {
    try {
      isCategoryLoading.value = true;
      String? token = await prefHandler.getLoginToken();

      Map<String, dynamic> param = {
        "PR_TOKEN": token ?? "",
      };

      CbtRequest(
        url: RSUrls.shortVideoTypeList,
        data: param,
      ).postRequest(
        beforeSend: () {},
        onSuccess: (data) {
          if (data["STATUS"] == "SUCCESS") {
            List<dynamic> list = data["DATA"] ?? [];
            categories.assignAll(
              list.map((e) => ShortVideoTypeModel.fromJson(e)).toList(),
            );
          }
          isCategoryLoading.value = false;
        },
        onError: (error) {
          isCategoryLoading.value = false;
        },
      );
    } catch (e) {
      isCategoryLoading.value = false;
    }
  }

  Future<void> fetchShortVideos() async {
    try {
      isLoading.value = true;
      String? token = await prefHandler.getLoginToken();

      Map<String, dynamic> param = {
        "PR_TOKEN": token ?? "",
      };
      if (selectedCategory.value != null) {
        param["PR_FILTER_DATA"] = {
          "PR_TYPE": selectedCategory.value!.rawJson
        };
      } else {
        param["PR_FILTER_DATA"] = null;
      }

      CbtRequest(
        url: RSUrls.shortVideoList,
        data: param,
      ).postRequest(
        beforeSend: () {},
        onSuccess: (data) {
          if (data["STATUS"] == "SUCCESS") {
            List<dynamic> list = data["DATA"] ?? [];
            videos.assignAll(
              list.map((e) => ShortVideoModel.fromJson(e)).toList(),
            );
          } else {
            RSLTSAM.showPresenceAlert(
              title: "Alert",
              message: data["MESSAGE"] ?? "Failed to load videos.",
              onCancel: () => Get.back(),
              onConfirm: () => Get.back(),
            );
          }
          isLoading.value = false;
        },
        onError: (error) {
          isLoading.value = false;
          RSLTSAM.showPresenceAlert(
            title: "Error",
            message: error.toString(),
            onCancel: () => Get.back(),
            onConfirm: () => Get.back(),
          );
        },
      );
    } catch (e) {
      isLoading.value = false;
      RSLTSAM.showPresenceAlert(
        title: "Error",
        message: e.toString(),
        onCancel: () => Get.back(),
        onConfirm: () => Get.back(),
      );
    }
  }

  void onCategorySelected(ShortVideoTypeModel? category) {
    selectedCategory.value = category;
    fetchShortVideos();
  }

  void toggleLike(int index) {
    final item = videos[index];
    item.isLiked = !item.isLiked;
    item.isLiked ? item.likes++ : item.likes--;
    videos.refresh();
  }

  void addComment(int index) {
    videos[index].comments++;
    videos.refresh();
  }

  void addShare(int index) {
    videos[index].shares++;
    videos.refresh();
  }
}