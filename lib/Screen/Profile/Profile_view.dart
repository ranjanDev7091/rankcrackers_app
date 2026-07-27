import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rank_crackers/Screen/Profile/profile_controller.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../widget/rs_t_i_b.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../constants/rs_c.dart';
import '../../../widget/styles/rs_style.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {

  final ProfileController controller =
  Get.find<ProfileController>();

  final ValueNotifier<Uint8List?> profileImageNotifier =
  ValueNotifier<Uint8List?>(null);

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  @override
  void dispose() {
    profileImageNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final p = controller.profile.value;

      return SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _dialogHeader("Profile Details"),

                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          RSColor.cbtTeal,
                          RSColor.cbtGreenAccent.withOpacity(.85),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        _buildProfileAvatar(
                          size: 88,
                          iconSize: 42,
                          showEditButton: true,
                        ),
                        const SizedBox(height: 12),

                        RSText(
                          p.name.isEmpty ? "User" : p.name,
                          style: TStyle.f18_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 6),

                        RSText(
                          p.qualification.isEmpty
                              ? "Student"
                              : p.qualification,
                          style: TStyle.f12_M.styleWith(
                            color: Colors.white.withOpacity(.92),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  _profileInfoTile(
                    icon: Icons.person_outline_rounded,
                    title: "Full Name",
                    value: p.name,
                  ),

                  const SizedBox(height: 12),

                  _profileInfoTile(
                    icon: Icons.email_outlined,
                    title: "Email Address",
                    value: p.email,
                  ),

                  const SizedBox(height: 12),

                  _profileInfoTile(
                    icon: Icons.call_outlined,
                    title: "Mobile Number",
                    value: p.phone,
                  ),

                  const SizedBox(height: 12),

                  _profileInfoTile(
                    icon: Icons.male_rounded,
                    title: "Gender",
                    value: p.gender,
                  ),

                  const SizedBox(height: 12),

                  _profileInfoTile(
                    icon: Icons.school_outlined,
                    title: "Qualification",
                    value: p.qualification,
                  ),

                  const SizedBox(height: 12),

                  _profileInfoTile(
                    icon: Icons.work_outline_rounded,
                    title: "Job Role",
                    value: p.jobRole,
                  ),

                  const SizedBox(height: 12),

                  _profileInfoTile(
                    icon: Icons.home,
                    title: "City",
                    value: p.city,
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: Get.back,
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: RSText(
                                "Close",
                                style: TStyle.f14_B.styleWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            _showEditProfileDialog();
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  RSColor.cbtTeal,
                                  RSColor.cbtGreenAccent.withOpacity(0.85),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: RSColor.cbtTeal.withOpacity(0.25),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Center(
                              child: RSText(
                                "Edit Profile",
                                style: TStyle.f14_B.styleWith(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  void _showEditProfileDialog() {
    controller.setProfileEditData();

    String selectedGender = controller.profileGenderController.text;
    String selectedQualification = controller.profileQualificationController.text;

    Get.dialog(
      StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _dialogHeader("Edit Profile"),
                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            RSColor.cbtTeal,
                            RSColor.cbtGreenAccent.withOpacity(0.85),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          _buildProfileAvatar(
                            size: 62,
                            iconSize: 28,
                            showEditButton: true,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: RSText(
                              "Update your profile information",
                              style: TStyle.f16_B.styleWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    _premiumEditField(
                      controller: controller.profileNameController,
                      title: "Full Name",
                      hint: "Enter full name",
                      icon: Icons.person_outline_rounded,
                      keyboardType: TextInputType.name,
                    ),

                    const SizedBox(height: 14),

                    _profileDropdown(
                      title: "Gender",
                      icon: Icons.wc_rounded,
                      value: selectedGender,
                      items: controller.genderList,
                      onChanged: (value) {
                        setDialogState(() {
                          selectedGender = value ?? "";
                          controller.profileGenderController.text = selectedGender;
                        });
                      },
                    ),

                    const SizedBox(height: 14),

                    _profileDropdown(
                      title: "Qualification",
                      icon: Icons.school_outlined,
                      value: selectedQualification,
                      items: controller.qualificationList,
                      onChanged: (value) {
                        setDialogState(() {
                          selectedQualification = value ?? "";
                          controller.profileQualificationController.text =
                              selectedQualification;
                        });
                      },
                    ),

                    const SizedBox(height: 14),

                    _premiumEditField(
                      controller: controller.profileCityController,
                      title: "City",
                      hint: "Enter City Name",
                      icon: Icons.location_city_outlined,
                      keyboardType: TextInputType.text,
                    ),

                    const SizedBox(height: 22),

                    Obx(() {
                      return Row(
                        children: [
                          Expanded(
                            child: _dialogButton(
                              title: "Cancel",
                              isPrimary: false,
                              onTap: Get.back,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _dialogButton(
                              title: controller.profileUpdating.value
                                  ? "Saving..."
                                  : "Save Changes",
                              isPrimary: true,
                              onTap: controller.profileUpdating.value
                                  ? null
                                  : controller.updateProfile,
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      barrierDismissible: true,
    );
  }


  Future<void> _pickProfileImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile == null) return;

    final bytes = await pickedFile.readAsBytes();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image_bytes', base64Encode(bytes));

    profileImageNotifier.value = bytes;
  }

  Future<void> _loadProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('profile_image_bytes');

    if (data == null || data.isEmpty) return;

    profileImageNotifier.value = base64Decode(data);
  }

  Future<void> _removeProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('profile_image_path');
    profileImageNotifier.value = null;
    RSLTSAM.showSnack(
      title: "Removed",
      message: "Profile image removed",
    );
  }

  void _showProfileImageBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(18),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(height: 18),
              RSText(
                "Profile Image",
                style: TStyle.f16_B.styleWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff1B1B1B),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        if (Get.isBottomSheetOpen ?? false) {
                          Get.back();
                        }
                        await Future.delayed(const Duration(milliseconds: 150));
                        await _pickProfileImage();
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: RSColor.cbtTeal.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.photo_library_outlined,
                              color: RSColor.cbtTeal,
                              size: 28,
                            ),
                            const SizedBox(height: 8),
                            RSText(
                              "Choose Image",
                              style: TStyle.f12_B.styleWith(
                                color: RSColor.cbtTeal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        if (Get.isBottomSheetOpen ?? false) {
                          Get.back();
                        }
                        await Future.delayed(const Duration(milliseconds: 150));
                        await _removeProfileImage();
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.delete_outline_rounded,
                              color: Colors.red,
                              size: 28,
                            ),
                            const SizedBox(height: 8),
                            RSText(
                              "Remove",
                              style: TStyle.f12_B.styleWith(
                                color: Colors.red,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }





  void _showSnackBar({
    required String title,
    required String message,
    Color backgroundColor = Colors.black87,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }

  //==========================
  // WIDGETS
  //==========================

  Widget _buildProfileAvatar({
    double size = 88,
    double iconSize = 42,
    bool showEditButton = false,
  }) {
    return ValueListenableBuilder<Uint8List?>(
      valueListenable: profileImageNotifier,
      builder: (context, bytes, _) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: size,
              width: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.18),
                border: Border.all(
                  color: Colors.white.withOpacity(0.25),
                  width: 2,
                ),
                image: bytes != null
                    ? DecorationImage(
                  image: MemoryImage(bytes),
                  fit: BoxFit.cover,
                )
                    : null,
              ),
              child: bytes == null
                  ? Icon(Icons.person, color: Colors.white, size: iconSize)
                  : null,
            ),
            if (showEditButton)
              Positioned(
                bottom: -2,
                right: -2,
                child: InkWell(
                  onTap: _showProfileImageBottomSheet,
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: RSColor.cbtTeal,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.edit_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }


  Widget _dialogHeader(String title) {
    return Row(
      children: [
        Expanded(
          child: RSText(
            title,
            style: TStyle.f18_B.styleWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xff1B1B1B),
            ),
          ),
        ),
        InkWell(
          onTap: () => Get.back(),
          borderRadius: BorderRadius.circular(30),
          child: Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: RSColor.cbtTeal.withOpacity(0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.close_rounded,
              color: RSColor.cbtTeal,
              size: 22,
            ),
          ),
        ),
      ],
    );
  }


  Widget _dialogButton({
    required String title,
    required bool isPrimary,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: isPrimary ? null : Colors.grey.shade100,
          gradient: isPrimary
              ? LinearGradient(
            colors: [
              RSColor.cbtTeal,
              RSColor.cbtGreenAccent.withOpacity(0.85),
            ],
          )
              : null,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: RSText(
            title,
            style: TStyle.f14_B.styleWith(
              fontWeight: FontWeight.w700,
              color: isPrimary ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  Widget _profileDropdown({
    required String title,
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    final selectedValue = items.contains(value) ? value : null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffF8FAFB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSText(
            title,
            style: TStyle.f14_B.styleWith(
              fontWeight: FontWeight.w600,
              color: const Color(0xff1B1B1B),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedValue,
                hint: Text("Select $title"),
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: RSColor.cbtTeal,
                ),
                items: items.map((e) {
                  return DropdownMenuItem<String>(
                    value: e,
                    child: Row(
                      children: [
                        Icon(icon, size: 18, color: RSColor.cbtTeal),
                        const SizedBox(width: 8),
                        Text(e),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileInfoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xffF7F9FA),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: RSColor.cbtTeal.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: RSColor.cbtTeal, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  title,
                  style: TStyle.f12_M.styleWith(
                    color: Colors.black.withOpacity(0.55),
                  ),
                ),
                const SizedBox(height: 4),
                RSText(
                  value,
                  maxLine: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TStyle.f14_B.styleWith(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff1B1B1B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _premiumEditField({
    required TextEditingController controller,
    required String title,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? prefixText,
    String? suffixText,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffF8FAFB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: RSColor.cbtTeal.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSText(
            title,
            style: TStyle.f14_B.styleWith(
              fontWeight: FontWeight.w600,
              color: const Color(0xff1B1B1B),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xff1B1B1B),
              ),
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                prefixIcon: Icon(icon, color: RSColor.cbtTeal, size: 20),
                prefixText: prefixText != null ? "$prefixText " : null,
                suffixText: suffixText,
                prefixStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.85),
                ),
                suffixStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.60),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}