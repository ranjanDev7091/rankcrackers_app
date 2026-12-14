import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_success_controller.dart';

class OlympiadSuccessView extends GetView<OlympiadSuccessController> {
  const OlympiadSuccessView({super.key});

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
          "Participation Successful",
          style: PjsStyle.f16_B.styleWith(
            fontWeight: FontWeight.w700,
            color: RSColor.cbtBlack,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // 👇 Success Illustration Image Path Added Here
            Image.asset(
              'assets/Images/success_illustration.png',
              height: 150,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                // Fallback icon agar image path na mile
                return Container(
                  height: 120, width: 120,
                  decoration: BoxDecoration(
                    color: RSColor.cbtTeal.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.verified_rounded, size: 60, color: RSColor.cbtTeal),
                );
              },
            ),
            const SizedBox(height: 20),

            // Heading & Subheading
            RSText(
              "Participation Successful!",
              style: PjsStyle.f18_B.styleWith(
                color: const Color(0xff123B44),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            RSText(
              "You're all set for the Science Olympiad 2026.",
              style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Exam Info Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Badge Tag
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xffE0F2F1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.military_tech, size: 14, color: RSColor.cbtTeal),
                        const SizedBox(width: 4),
                        RSText("SCIENCE OLYMPIAD 2026", style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Date & Time
                  RSText(
                    "12 Sept 2026 • 10:00 AM",
                    style: PjsStyle.f16_B.styleWith(
                      color: const Color(0xff123B44),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Divider(color: Colors.grey.shade200, thickness: 1),
                  ),

                  // Registration ID Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RSText("Registration ID:", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Obx(() => RSText(
                          controller.registrationId.value,
                          style: PjsStyle.f12_B.styleWith(
                            color: const Color(0xff123B44),
                            fontWeight: FontWeight.bold,
                          ),
                        )),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Info Notification Box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xffE0F2F1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle_outline, color: const Color(0xff00695C), size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: RSText(
                      "We've sent the registration details to your registered email and mobile number.",
                      style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C)),maxLine: 2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            InkWell(
              onTap: () {
                Get.toNamed(Routes.OLYMPIAD);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xff00363A),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: RSText(
                    "GO TO HOME",
                    style: PjsStyle.f14_B.styleWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: controller.viewOlympiadDetails,
              child: RSText(
                "View Olympiad Details",
                style: PjsStyle.f12_B.styleWith(
                  color: const Color(0xff00363A),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}