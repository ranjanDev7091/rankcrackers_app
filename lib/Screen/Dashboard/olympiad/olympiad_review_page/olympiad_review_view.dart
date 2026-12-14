import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_review_controller.dart';

class OlympiadReviewView extends GetView<OlympiadReviewController> {
  const OlympiadReviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FBFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.05),
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: controller.closeReview,
          icon: const Icon(Icons.close, size: 20, color: Color(0xff123B44)),
        ),
        title: RSText("Review Answers", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.timer_outlined, size: 20, color: Color(0xff00695C)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top ID & Status Header Card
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
                          RSText("WO-2026-8842", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: const Color(0xffE0F2F1), borderRadius: BorderRadius.circular(6)),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle, size: 10, color: Color(0xff00695C)),
                                const SizedBox(width: 2),
                                RSText("Verified", style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      RSText("Class 6: Advanced", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Solved Progress Box inside card
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xffF8FBFA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 40, width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xff00695C), width: 2),
                          ),
                          alignment: Alignment.center,
                          child: RSText("17", style: PjsStyle.f12_B.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RSText("17 of 20 Solved", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                              RSText("3 marked questions await your final review.", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Stats Breakdown Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildReviewStat("Total", "20"),
                      Container(height: 25, width: 1, color: Colors.grey.shade200),
                      _buildReviewStat("Answered", "17"),
                      Container(height: 25, width: 1, color: Colors.grey.shade200),
                      _buildReviewStat("To Review", "3"),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Filter Chips (All Questions vs Flagged)
            Row(
              children: [
                ActionChip(
                  label: RSText("📋 All Questions (20)", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44))),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: Colors.grey.shade300)),
                  onPressed: () => controller.toggleFilter(false),
                ),
                const SizedBox(width: 8),
                ActionChip(
                  label: RSText("⭐ Flagged (3)", style: PjsStyle.f12_B.styleWith(color: Colors.white)),
                  backgroundColor: const Color(0xff00695C),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  onPressed: () => controller.toggleFilter(true),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Exam Strategy Banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xffE0F2F1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_outline, color: Color(0xff00695C), size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: RSText(
                      "You marked 3 questions for review. Re-evaluating these key items can safely lock in critical percentiles before submission.",
                      maxLine: 4,style: PjsStyle.f10_M.styleWith(color: const Color(0xff00363A)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            RSText("Flagged for Review (3)", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // List of Flagged Questions Cards (Mocked as per screenshot)
            _buildQuestionReviewCard(
              qNo: "Q1",
              category: "PHYSICS",
              timeInfo: "⏱️ 14s",
              question: "A block of mass 2kg is pulled across a rough horizontal surface with constant acceleration...",
              currentAnswer: "Option C: 12 N",
              onTapOpen: () => controller.openQuestion(0),
            ),
            _buildQuestionReviewCard(
              qNo: "Q7",
              category: "BIO-CHEM",
              timeInfo: "⏱️ 45s",
              question: "Identify the organelle directly responsible for aerobic ATP synthesis via oxidative phosphorylation across its inner cristae...",
              currentAnswer: "Option B: Mitochondria",
              onTapOpen: () => controller.openQuestion(6),
            ),
            _buildQuestionReviewCard(
              qNo: "Q15",
              category: "CHEMISTRY",
              timeInfo: "⏱️ 28s",
              question: "Calculate the molarity of a homogenous solution prepared by completely dissolving 5.8 grams of pure sodium hydroxide (NaOH)...",
              currentAnswer: "Option D: 0.50 M",
              onTapOpen: () => controller.openQuestion(14),
            ),
            const SizedBox(height: 20),

            // Bottom Question Navigator Grid inside Review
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
                      RSText("Question Navigator", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                      RSText("20 Questions", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: 20,
                    itemBuilder: (context, index) {
                      bool isAnswered = index < 17; // Mock answered count
                      bool isFlagged = index == 0 || index == 6 || index == 14;

                      return InkWell(
                        onTap: () => controller.openQuestion(index),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isAnswered ? const Color(0xffE0F2F1) : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: isFlagged ? const Color(0xff00695C) : Colors.transparent, width: 1.5),
                          ),
                          alignment: Alignment.center,
                          child: RSText(
                            "${index + 1}",
                            style: PjsStyle.f12_B.styleWith(
                              color: isAnswered ? const Color(0xff00695C) : Colors.grey.shade600,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewStat(String title, String count) {
    return Column(
      children: [
        RSText(title, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
        const SizedBox(height: 2),
        RSText(count, style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuestionReviewCard({
    required String qNo,
    required String category,
    required String timeInfo,
    required String question,
    required String currentAnswer,
    required VoidCallback onTapOpen,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xff00363A), borderRadius: BorderRadius.circular(6)),
                    child: RSText(qNo, style: PjsStyle.f10_M.styleWith(color: Colors.white, fontWeight: FontWeight.bold),maxLine: 10,),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xffE0F2F1), borderRadius: BorderRadius.circular(6)),
                    child: RSText(category, style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold),maxLine: 10,),
                  ),
                ],
              ),
              RSText(timeInfo, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500),maxLine:10,),
            ],
          ),
          const SizedBox(height: 10),
          RSText(question, style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44)),maxLine: 10,),
          const SizedBox(height: 12),

          // Selected Response Box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xffF8FBFA),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RSText("Current Response", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
                    const SizedBox(height: 2),
                    RSText(currentAnswer, style: PjsStyle.f12_B.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
                  ],
                ),
                const Icon(Icons.check_circle, color: Color(0xff00695C), size: 18),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Open Question Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onTapOpen,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff00363A),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.open_in_new_rounded, color: Colors.white, size: 14),
                  const SizedBox(width: 6),
                  RSText("Open Question", style: PjsStyle.f12_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}