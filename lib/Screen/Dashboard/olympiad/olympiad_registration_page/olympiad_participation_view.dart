import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_participation_controller.dart';

class OlympiadParticipationView extends GetView<OlympiadParticipationController> {
  const OlympiadParticipationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FBFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.05),
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: RSColor.cbtBlack),
        ),
        title: RSText(
          "Olympiad Participation",
          style: PjsStyle.f16_B.styleWith(
            fontWeight: FontWeight.w700,
            color: RSColor.cbtBlack,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Top Icon Badge
            Container(
              height: 56, width: 56,
              decoration: BoxDecoration(
                color: RSColor.cbtTeal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RSColor.cbtTeal.withOpacity(0.3)),
              ),
              child: Icon(Icons.military_tech_rounded, color: RSColor.cbtTeal, size: 30),
            ),
            const SizedBox(height: 12),
            RSText("SCIENCE OLYMPIAD", style: PjsStyle.f10_M.styleWith(color: RSColor.cbtTeal, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            RSText("Secure Your Spot", style: PjsStyle.f18_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            RSText("Register now to participate in the upcoming Olympiad.", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: RSColor.cbtTeal.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
              child: RSText("• REGISTRATION OPEN", style: PjsStyle.f10_M.styleWith(color: RSColor.cbtTeal, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),

            // Exam Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RSText("SCIENCE OLYMPIAD 2026", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _iconTextInfo(Icons.calendar_today_outlined, "12 Sept 2026")),
                      Expanded(child: _iconTextInfo(Icons.access_time_rounded, "10:00 - 10:30 AM")),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _iconTextInfo(Icons.school_outlined, "Class 6")),
                      Expanded(child: _iconTextInfo(Icons.description_outlined, "20 Questions")),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _iconTextInfo(Icons.timer_outlined, "30 Minutes"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // User Details Section
            Align(
              alignment: Alignment.centerLeft,
              child: RSText("Your Details", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),

            _buildTextField("Full Name", controller.nameController, false),
            const SizedBox(height: 12),
            _buildTextField("Email", controller.emailController, false),
            const SizedBox(height: 12),
            _buildTextField("Mobile", controller.phoneController, false),
            const SizedBox(height: 12),

            // 👇 Class Dropdown Field
            _buildClassDropdownField(),

            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerLeft,
              child: RSText("Select your appropriate class for the Olympiad.", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
            ),
            const SizedBox(height: 16),

            // Info box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xffE0F2F1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Color(0xff00695C), size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: RSText(
                      "Your registered details will be used for the Olympiad participation record.",
                      style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Checkbox Confirmation
            Obx(() => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 24, width: 24,
                  child: Checkbox(
                    value: controller.isConfirmed.value,
                    onChanged: controller.toggleConfirmation,
                    activeColor: RSColor.cbtTeal,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: RSText(
                    "I confirm that the above details are correct and I want to participate in this Olympiad.",
                    style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade700,),maxLine:4,
                  ),
                ),
              ],
            )),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(() => InkWell(
                onTap: controller.isLoading.value ? null : controller.registerForOlympiad,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xff00363A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: controller.isLoading.value
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RSText("REGISTER FOR OLYMPIAD", style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                      ],
                    ),
                  ),
                ),
              )),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, color: Color(0xff00897B), size: 14),
                  const SizedBox(width: 4),
                  RSText("Free Registration", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconTextInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey.shade600),
        const SizedBox(width: 6),
        RSText(text, style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade700)),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController textController, bool isLocked) {
    // 🔍 Check karein ki ye konsa field hai aur uske hisaab se error state bind karein
    RxBool? errorState;
    if (label == "Full Name") {
      errorState = controller.isNameError;
    } else if (label == "Email") {
      errorState = controller.isEmailError;
    } else if (label == "Mobile") {
      errorState = controller.isPhoneError;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RSText(label, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        // 🔴 Obx wrap kiya hai taaki reactive red border mil sake
        Obx(() => TextField(
          controller: textController,
          enabled: !isLocked,
          style: PjsStyle.f14_B.styleWith(color: RSColor.cbtBlack),
          decoration: InputDecoration(
            filled: true,
            fillColor: isLocked ? Colors.grey.shade100 : Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: (errorState != null && errorState.value) ? Colors.redAccent.shade100 : Colors.grey.shade300,
                width: (errorState != null && errorState.value) ? 1.5 : 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: (errorState != null && errorState.value) ? Colors.redAccent.shade100 : RSColor.cbtTeal,
                width: (errorState != null && errorState.value) ? 1.5 : 1,
              ),
            ),
            disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
          ),
        )),
      ],
    );
  }
  // 👇 Class Dropdown Widget
  Widget _buildClassDropdownField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RSText("Class", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Obx(() => DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: controller.selectedClass.value,
              isExpanded: true,
              icon: Icon(Icons.keyboard_arrow_down_rounded, color: RSColor.cbtTeal),
              items: controller.classList.map((String className) {
                return DropdownMenuItem<String>(
                  value: className,
                  child: RSText(className, style: PjsStyle.f14_B.styleWith(color: RSColor.cbtBlack)),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  controller.updateSelectedClass(newValue);
                }
              },
            ),
          )),
        ),
      ],
    );
  }
}