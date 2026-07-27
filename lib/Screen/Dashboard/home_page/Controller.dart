import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Profile/profile_model.dart';
import '../../Profile/profile_provider.dart';

class Dashboard_Controller extends GetxController {
  RxInt currentIndex = 0.obs;
  RxInt notificationCount = 0.obs;
  RxBool isLoading = true.obs;
  RxBool isAppbar = false.obs;
  RxBool profileLoading = false.obs;
  RxBool profileUpdating = false.obs;

  Rx<ProfileModel> profile = ProfileModel().obs;

  final profileNameController = TextEditingController();
  final profileGenderController = TextEditingController();
  final profileQualificationController = TextEditingController();
  final profileCityController = TextEditingController();


  @override
  void dispose(){
    super.dispose();
    profileNameController.dispose();
    profileGenderController.dispose();
    profileQualificationController.dispose();
    profileCityController.dispose();
  }

  final List<String> genderList = ["Male", "Female", "Other"];

  final List<String> qualificationList = [
    "10th",
    "12th",
    "Diploma",
    "Graduation",
    "Post Graduation",
    "Mca",
    "PHD",
    "Other",
  ];

  final ProfileProvider profileProvider = ProfileProvider();

  @override
  void onInit() {
    super.onInit();
    getProfile();

    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
    });
  }

  @override
  void onClose() {
    profileNameController.dispose();
    profileGenderController.dispose();
    profileQualificationController.dispose();
    profileCityController.dispose();
    super.onClose();
  }

  void getProfile() {
    profileLoading.value = true;

    profileProvider.getProfile(
      onSuccess: (data) {
        profile.value = data;
        profileNameController.text = data.name;
        profileGenderController.text = data.gender;
        profileQualificationController.text = data.qualification;
        profileCityController.text = data.city;

        profileLoading.value = false;
      },
      onError: (error) {
        profileLoading.value = false;
        Get.snackbar("Error", error.toString());
      },
    );
  }

  void setProfileEditData() {
    profileNameController.text = profile.value.name;
    profileGenderController.text = profile.value.gender;
    profileQualificationController.text = profile.value.qualification;
    profileCityController.text = profile.value.city;
  }

  void updateProfile() {
    final name = profileNameController.text.trim();
    final gender = profileGenderController.text.trim();
    final qualification = profileQualificationController.text.trim();
    final city = profileCityController.text.trim();

    if (name.isEmpty) {
      Get.snackbar("Required", "Please enter name");
      return;
    }

    if (gender.isEmpty) {
      Get.snackbar("Required", "Please select gender");
      return;
    }

    if (qualification.isEmpty) {
      Get.snackbar("Required", "Please select qualification");
      return;
    }

    profileUpdating.value = true;

    profileProvider.editProfile(
      name: name,
      gender: gender,
      qualification: qualification,
      profileImg: "",
      city: city,
      onSuccess: (message) {
        profileUpdating.value = false;

        if (Get.isDialogOpen == true) {
          Get.back();
        }

        Get.snackbar("Success", message);
        getProfile();
      },
      onError: (error) {
        profileUpdating.value = false;
        Get.snackbar("Error", error.toString());
      },
    );
  }

  void increaseBadge() {
    notificationCount.value++;
  }

  void showLogoutDialog({
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
  }) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          width: 320,
          padding: const EdgeInsets.only(bottom: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                  ),
                  gradient: LinearGradient(
                    colors: [Color(0xff10808C), Color(0xff46A765)],
                  ),
                ),
                child: const Text(
                  "Logout",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Are you sure you want to logout from your account?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    height: 1.5,
                    color: Colors.black.withOpacity(0.70),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Get.back();
                          onCancel?.call();
                        },
                        child: Container(
                          height: 48,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xffF4F7F8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text("Cancel"),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Get.back();
                          onConfirm();
                        },
                        child: Container(
                          height: 48,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xff10808C), Color(0xff46A765)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Logout",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}