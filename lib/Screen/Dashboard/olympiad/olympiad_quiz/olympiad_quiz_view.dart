import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_quiz_controller.dart';

class OlympiadQuizView extends GetView<OlympiadQuizController> {
  const OlympiadQuizView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false, // 🛑 Back button aur gesture ko block karega
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;
          // Slide ya physical back button dabane par ye popup aayega
          _showExitConfirmationDialog(context);
        },
        child: Scaffold(
          backgroundColor: const Color(0xffF8FBFA),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 1,
            shadowColor: Colors.black.withOpacity(0.05),
            scrolledUnderElevation: 0,
            centerTitle: false,
            // 👇 Yahan leading arrow par bhi popup ka method laga diya hai
            leading: InkWell(
              onTap: () => _showExitConfirmationDialog(context),
              child: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: RSColor.cbtBlack),
            ),
            title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, color: Colors.amber, size: 18),
            const SizedBox(width: 6),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText("SCIENCE OLYMPIAD", style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
                RSText("CLASS 6", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
              ],
            ),
          ],
        ),
        actions: [
          // Timer Container
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xffE0F2F1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.timer_outlined, size: 14, color: Color(0xff00695C)),
                const SizedBox(width: 4),
                Obx(() => RSText(
                  controller.formattedTimer,
                  style: PjsStyle.f12_B.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold),
                )),
              ],
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Color(0xff004D40)));
        }

        if (controller.questionsList.isEmpty) {
          return Center(child: RSText("No questions available."));
        }

        final currentQ = controller.questionsList[controller.currentIndex.value];
        int totalQ = controller.questionsList.length;
        int currentNum = controller.currentIndex.value + 1;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Question Progress & Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RSText("Question ${currentNum < 10 ? '0$currentNum' : currentNum}", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const CircleAvatar(radius: 4, backgroundColor: Color(0xff00897B)),
                        const SizedBox(width: 4),
                        RSText("LIVE", style: PjsStyle.f10_M.styleWith(color: const Color(0xff00897B), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 8),

              // Progress Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: currentNum / totalQ,
                  backgroundColor: Colors.grey.shade200,
                  color: RSColor.cbtTeal,
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 4),
              RSText("${totalQ - currentNum} questions remaining", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
              const SizedBox(height: 16),

              // Question Card Box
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
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: const Color(0xffE0F2F1), borderRadius: BorderRadius.circular(6)),
                          child: RSText("SINGLE CHOICE", style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
                        ),
                        RSText("QUESTION ${currentNum < 10 ? '0$currentNum' : currentNum}", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade400, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    RSText(
                      currentQ.questionText,
                      style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              RSText("Choose the correct answer", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
              RSText("Select one option", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
              const SizedBox(height: 12),

              // Options List
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: currentQ.options.length,
                  itemBuilder: (context, index) {
                    bool isSelected = currentQ.selectedOptionIndex == index;
                    return GestureDetector(
                      onTap: () => controller.selectOption(index),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? RSColor.cbtTeal : Colors.grey.shade300,
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 20, width: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: isSelected ? RSColor.cbtTeal : Colors.grey.shade400, width: isSelected ? 6 : 2),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: RSText(
                                currentQ.options[index],
                                style: PjsStyle.f14_B.styleWith(
                                  color: isSelected ? const Color(0xff123B44) : Colors.grey.shade800,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Mark for Review & Question Navigator Bar
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     TextButton.icon(
              //       onPressed: controller.toggleMarkForReview,
              //       icon: Icon(
              //         currentQ.isMarkedForReview ? Icons.star : Icons.star_border,
              //         color: Colors.amber,
              //         size: 18,
              //       ),
              //       label: RSText("Mark for Review", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44))),
              //     ),
              //
              //     // Question Navigator Button
              //     InkWell(
              //       onTap: () => _showQuestionNavigator(context),
              //       child: Container(
              //         padding: const EdgeInsets.symmetric(horizontal:4, vertical: 8),
              //         decoration: BoxDecoration(
              //           color: Colors.white,
              //           borderRadius: BorderRadius.circular(10),
              //           border: Border.all(color: Colors.grey.shade300),
              //         ),
              //         child: Row(
              //           children: [
              //             const Icon(Icons.grid_view_rounded, size: 16, color: Color(0xff004D40)),
              //             const SizedBox(width: 6),
              //             RSText("Question Navigator", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44))),
              //             const SizedBox(width: 4),
              //             RSText("  $currentNum / $totalQ", style: PjsStyle.f12_B.styleWith(color: Colors.grey.shade500)),
              //             const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
              //           ],
              //         ),
              //       ),
              //     )
              //   ],
              // ),

              // Mark for Review & Question Navigator Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: controller.toggleMarkForReview,
                    icon: Icon(
                      currentQ.isMarkedForReview ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 18,
                    ),
                    label: RSText("Mark for Review", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44))),
                  ),

                  // Question Navigator Button (Flexible & Overflow Proof)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: InkWell(
                        onTap: () => _showQuestionNavigator(context),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.grid_view_rounded, size: 16, color: Color(0xff004D40)),
                              const SizedBox(width: 4),
                              // 🔤 Flexible text wrapper taaki bade numbers par bhi overflow na ho
                              Flexible(
                                child: RSText(
                                  "Navigator ($currentNum/$totalQ)",
                                  style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44)),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 2),
                              const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        );
      }),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: controller.previousQuestion,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: RSColor.cbtTeal),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.arrow_back, color: Color(0xff004D40), size: 16),
                      const SizedBox(width: 8),
                      RSText("Previous", style: PjsStyle.f14_B.styleWith(color: const Color(0xff004D40), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // 👇 Check karein ki kya ye aakhri question hai ya nahi
                    if (controller.currentIndex.value < controller.questionsList.length - 1) {
                      controller.nextQuestion(); // Agla question layega
                    } else {
                      // Agar aakhri question hai, toh naya wala premium submit popup khol dega!
                      _showSubmitConfirmationDialog(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff00363A),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RSText("Next", style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    )
    );
  }

  // Question Navigator Bottom Sheet
  void _showQuestionNavigator(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RSText("Question Navigator", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            SizedBox(
              height: 200,
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: controller.questionsList.length,
                itemBuilder: (context, index) {
                  bool isAnswered = controller.questionsList[index].selectedOptionIndex != null;
                  bool isCurrent = controller.currentIndex.value == index;

                  return InkWell(
                    onTap: () => controller.jumpToQuestion(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isAnswered ? const Color(0xff00695C) : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: isCurrent ? Colors.amber : Colors.transparent, width: 2),
                      ),
                      alignment: Alignment.center,
                      child: RSText(
                        "${index + 1}",
                        style: PjsStyle.f14_B.styleWith(
                          color: isAnswered ? Colors.white : Colors.grey.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showExitConfirmationDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        elevation: 10,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🌟 Premium Top Warning Icon Badge
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.redAccent,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),

              // Title
              RSText(
                "Leave Quiz?",
                style: PjsStyle.f16_B.styleWith(
                  color: const Color(0xff123B44),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // Subtitle Message
              RSText(
                "Your ongoing test progress might be affected or submitted. Are you sure you want to exit?",maxLine: 3,
                style: PjsStyle.f12_M.styleWith(
                  color: Colors.grey.shade600,

                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Action Buttons Row
              Row(
                children: [
                  // Exit Button (Subtle Outline)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back(); // Close dialog first
                        controller.onClose(); // Stop timer
                        Get.toNamed(Routes.OLYMPIAD);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: RSText(
                        "Exit",
                        style: PjsStyle.f14_B.styleWith(
                          color: Colors.red.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Stay in Test Button (Solid Primary Color)
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Get.back(), // Just close dialog and stay
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff00363A),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: RSText(
                        "Stay in Test",
                        style: PjsStyle.f14_B.styleWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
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
      barrierDismissible: false, // User outside tap karke isko band nahi kar payega (forced choice)
    );
  }

  // 🏆 Submit Olympiad Confirmation Popup (Figma Design Match)
  void _showSubmitConfirmationDialog(BuildContext context) {
    int total = controller.questionsList.length;
    int answered = controller.questionsList.where((q) => q.selectedOptionIndex != null).length;
    int unanswered = total - answered;
    int toReview = controller.questionsList.where((q) => q.isMarkedForReview).length;

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xffE0F2F1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.assignment_turned_in_rounded, color: Color(0xff00695C), size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText("Submit Olympiad?", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                        const SizedBox(height: 2),
                        RSText("You're about to submit your answers.", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.back(),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, size: 18, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xffF8FBFA),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(Icons.check_circle_outline_rounded, const Color(0xff00695C), "$answered", "Answered"),
                    Container(height: 35, width: 1, color: Colors.grey.shade300),
                    _buildStatItem(Icons.radio_button_unchecked_rounded, Colors.grey.shade500, "$unanswered", "Unanswered"),
                    Container(height: 35, width: 1, color: Colors.grey.shade300),
                    _buildStatItem(Icons.bookmark_border_rounded, Colors.amber.shade700, "$toReview", "To Review"),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xffFFF3E0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, color: Color(0xffE65100), size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RSText(
                        "Once submitted, you won't be able to change your answers.",maxLine: 2,
                        style: PjsStyle.f12_M.styleWith(color: const Color(0xffE65100)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    controller.submitQuiz();

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff00363A),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RSText("SUBMIT TEST", style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () { Get.back();
                    Get.toNamed(Routes.OLYMPIAD_REVIEW);
                    },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: RSText(
                    "REVIEW ANSWERS",
                    style: PjsStyle.f14_B.styleWith(color: const Color(0xff00363A), fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Widget _buildStatItem(IconData icon, Color iconColor, String count, String label) {
    return Column(
      children: [
        Icon(icon, size: 20, color: iconColor),
        const SizedBox(height: 4),
        RSText(count, style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        RSText(label, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
      ],
    );
  }
}