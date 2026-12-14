import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_result_controller.dart';

class OlympiadResultView extends GetView<OlympiadResultController> {
  const OlympiadResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FBFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.05),
        scrolledUnderElevation: 0,
        // leading: InkWell(
        //   onTap: controller.backToOlympiad,
        //   child: Icon(Icons.arrow_back_rounded, size: 20, color: RSColor.cbtBlack),
        // ),

        title: Center(child: RSText("Olympiad Result", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold))),
        // actions: [
        //   IconButton(
        //     onPressed: controller.shareResult,
        //     icon: const Icon(Icons.share_outlined, size: 20, color: Color(0xff123B44)),
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🏆 Trophy & Ring Badge Header
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 110, width: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xffB2DFDB), width: 2),
                    ),
                  ),
                  Container(
                    height: 94, width: 94,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xff80CBC4), width: 1.5),
                    ),
                  ),
                  Container(
                    height: 78, width: 78,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Color(0xffD4AF37), Color(0xffAA771C)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Icon(Icons.emoji_events, color: Colors.white, size: 36),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Obx(() => RSText(controller.olympiadTitle.value, style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold))),
            const SizedBox(height: 4),
            RSText("EXCELLENT WORK!", style: PjsStyle.f18_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Score Card Container
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                children: [
                  RSText("YOUR FINAL SCORE", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Obx(() => RSText(controller.scoreText.value, style: PjsStyle.f24_R.styleWith(color: const Color(0xff004D40), fontWeight: FontWeight.bold, ))),
                  const SizedBox(height: 12),

                  // Accuracy Pill
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xffE0F2F1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Obx(() => RSText(controller.accuracyText.value, style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold))),
                  ),
                  const SizedBox(height: 16),

                  // Rank & Percentile Banner Box inside card
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xff00363A),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 18),
                            const SizedBox(width: 6),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Obx(() => RSText(controller.percentileText.value, style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold))),
                                RSText("Percentile", style: PjsStyle.f10_M.styleWith(color: Colors.white70)),
                              ],
                            ),
                          ],
                        ),
                        Container(height: 30, width: 1, color: Colors.white24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(() => RSText(controller.rankText.value, style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold))),
                            Obx(() => RSText(controller.totalParticipants.value, style: PjsStyle.f10_M.styleWith(color: Colors.white70))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Stats Breakdown: Correct, Incorrect, Time Taken
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildResultStat(Icons.check_circle_outline_rounded, const Color(0xff00695C), "${controller.correctCount.value}", "Correct"),
                      Container(height: 35, width: 1, color: Colors.grey.shade200),
                      _buildResultStat(Icons.cancel_outlined, Colors.redAccent, "${controller.incorrectCount.value}", "Incorrect"),
                      Container(height: 35, width: 1, color: Colors.grey.shade200),
                      _buildResultStat(Icons.timer_outlined, const Color(0xff00695C), controller.timeTaken.value, "Time Taken"),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Performance Feedback Banner
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xffE0F2F1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.insights_rounded, color: Color(0xff00695C), size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() => RSText(controller.feedbackMessage.value, style: PjsStyle.f12_B.styleWith(color: const Color(0xff00363A), fontWeight: FontWeight.bold))),
                        const SizedBox(height: 2),
                        Obx(() => RSText(controller.feedbackSubMessage.value, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade700))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // View Solutions Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.viewSolutions,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff00363A),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RSText("VIEW SOLUTIONS", style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Bottom Footer Row: Back to Olympiad & Share Result
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: controller.backToOlympiad,
                  icon: const Icon(Icons.arrow_back, size: 16, color: Color(0xff00695C)),
                  label: RSText("Back to Olympiad", style: PjsStyle.f12_B.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
                ),
                TextButton.icon(
                  onPressed: controller.shareResult,
                  icon: const Icon(Icons.share, size: 16, color: Color(0xff123B44)),
                  label: RSText("Share Result", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultStat(IconData icon, Color iconColor, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 20, color: iconColor),
        const SizedBox(height: 4),
        RSText(value, style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        RSText(label, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
      ],
    );
  }
}