import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_instructions_controller.dart';

class OlympiadInstructionsView extends GetView<OlympiadInstructionsController> {
  const OlympiadInstructionsView({super.key});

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
          "Get Ready",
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
            Container(
              height: 56, width: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: RSColor.cbtTeal.withOpacity(0.1),
                border: Border.all(color: RSColor.cbtTeal.withOpacity(0.3)),
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/Images/trophy.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 12),
            RSText("You're Almost Ready!", style: PjsStyle.f18_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            RSText("Let's test your knowledge and see how high you can rank.", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600), textAlign: TextAlign.center),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: const Color(0xffE0F2F1), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.science_outlined, color: Color(0xff00695C), size: 24),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RSText("Science Olympiad", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                          const SizedBox(height: 2),
                          RSText("Class 6 • Round 1", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
                        ],
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Divider(color: Colors.grey, thickness: 0.2),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _summaryItem(Icons.help_outline_rounded, "20", "Questions"),
                      Container(height: 25, width: 1, color: Colors.grey.shade300),
                      _summaryItem(Icons.timer_outlined, "20 Min", "Duration"),
                      Container(height: 25, width: 1, color: Colors.grey.shade300),
                      _summaryItem(Icons.star_outline_rounded, "20", "Total Marks"),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Enter Participation ID Card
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.card_membership_rounded, color: Color(0xff123B44), size: 20),
                          const SizedBox(width: 8),
                          RSText("Enter Participation ID", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                        ],
                      ),
                      // Dynamic Verified Badge status
                      Obx(() => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: controller.isVerified.value ? const Color(0xffE0F2F1) : Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: RSText(
                          controller.isVerified.value ? "ID Verified" : "Pending",
                          style: PjsStyle.f10_M.styleWith(
                            color: controller.isVerified.value ? const Color(0xff00695C) : Colors.orange.shade800,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )),
                    ],
                  ),
                  const SizedBox(height: 8),
                  RSText("Enter the ID sent to your registered email (e.g., WO-2026-8842) to unlock test entry.", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
                  const SizedBox(height: 12),

                  // ID Input Field with Verify Button inside/outside
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xffF8FBFA),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.key_rounded, size: 18, color: Color(0xff00695C)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: controller.participationIdController,
                                  style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold),
                                  decoration: const InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    hintText: "WO-2026-8842",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Verify Button Added Here
                      ElevatedButton(
                        onPressed: controller.verifyParticipationId,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff00363A),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          elevation: 0,
                        ),
                        child: RSText("Verify", style: PjsStyle.f12_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.info, size: 12, color: Color(0xff00695C)),
                      const SizedBox(width: 4),
                      RSText("Participation ID verification required to start Olympiad.", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Before You Start Instructions List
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
                  RSText("BEFORE YOU START", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _instructionStep("1", Icons.timer_outlined, "20 minutes to complete", "You must complete the test within the given time."),
                  const Divider(height: 24, thickness: 0.2),
                  _instructionStep("2", Icons.description_outlined, "20 questions", "Each question carries 1 mark."),
                  const Divider(height: 24, thickness: 0.2),
                  _instructionStep("3", Icons.pause_circle_outline_rounded, "No pause allowed", "Once the test starts, the timer cannot be paused."),
                  const Divider(height: 24, thickness: 0.2),
                  _instructionStep("4", Icons.wifi_rounded, "Stay connected", "Make sure you have a stable internet connection."),
                  const Divider(height: 24, thickness: 0.2),
                  _instructionStep("5", Icons.lock_outline_rounded, "One attempt only", "Once the test is submitted, you cannot restart it."),
                  const Divider(height: 24, thickness: 0.2),
                  _instructionStep("6", Icons.videocam_outlined, "Camera permission required", "Keep your camera enabled throughout the test. Proctored live stream will be active."),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Notice Box at bottom of instructions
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
                      "Once you tap Start Olympiad, the timer will begin immediately.",
                      style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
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
              // Checkbox confirmation row
              Obx(() => Row(
                children: [
                  SizedBox(
                    height: 24, width: 24,
                    child: Checkbox(
                      value: controller.isAgreed.value,
                      onChanged: controller.toggleAgreement,
                      activeColor: RSColor.cbtTeal,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RSText(
                      "I have read and understood the instructions.",
                      style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade700),
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 12),

              // Bottom Status & Start Button Row
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText("STATUS", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Container(height: 8, width: 8, decoration: const BoxDecoration(color: Color(0xff00897B), shape: BoxShape.circle)),
                          const SizedBox(width: 4),
                          RSText("Test Is Live", style: PjsStyle.f12_B.styleWith(color: const Color(0xff00897B), fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Obx(() => InkWell(
                        onTap: controller.isAgreed.value ? controller.startOlympiadTest : null,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: controller.isAgreed.value
                                ? const Color(0xff00363A)
                                : Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RSText("Start Olympiad", style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget _summaryItem(IconData icon, String value, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal:20),
      decoration: BoxDecoration(
         color: const Color(0xffF8FBFA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: const Color(0xff008A80)),
          const SizedBox(height: 6),
          RSText(value, style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          RSText(title, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget _instructionStep(String stepNo, IconData icon, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: const Color(0xffE0F2F1),
          child: RSText(stepNo, style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 12),
        Icon(icon, size: 18, color: const Color(0xff455A64)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RSText(title, style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              RSText(subtitle, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
            ],
          ),
        ),
      ],
    );
  }
}