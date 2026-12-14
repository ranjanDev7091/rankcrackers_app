import 'dart:math' as math;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../../constants/rs_c.dart';
import '../../../../../widget/rs_t_i_b.dart';
import '../../../../../widget/styles/rs_style.dart';
import '../../../../app_route/app_pages.dart';
import 'result_controller.dart';

class ResultView extends StatelessWidget {
  // final int score;
  // final int correctAnswers;
  // final int wrongAnswers;
  // final int skippedAnswers;
  // final int rank;
  // final int totalStudents;
  //
  // final String examTitle;
  // final String subExamTitle;
  // final String setTitle;
  // final int durationMinutes;
  // final int testId;

  // const ResultView({
  //   super.key,
  //   required this.score,
  //   required this.correctAnswers,
  //   required this.wrongAnswers,
  //   required this.skippedAnswers,
  //   required this.rank,
  //   required this.totalStudents,
  //
  //
  //
  //   required this.examTitle,
  //   required this.subExamTitle,
  //   required this.setTitle,
  //   required this.durationMinutes,
  //   required this.testId,
  // });

  ResultView({super.key});

  final controller = Get.find<ResultController>();

  int get totalQuestions => controller.result.value?.totalQuestions ?? 0;

  int get attempted => controller.result.value?.attemptedQuestions ?? 0;

  double get accuracy {
    final data = controller.result.value;

    if (data == null) return 0;

    if (data.attemptedQuestions == 0) return 0;

    return (data.correctAnswers / data.attemptedQuestions) * 100;
  }

  // double get percentile {
  //   if (totalStudents <= 0) return 0;
  //   return ((totalStudents - rank) / totalStudents) * 100;
  // }
  double get percentile {
    if (10 <= 0) return 0;
    return ((10 - 1) / 10) * 100;
  }

  // String get performanceTitle {
  //   if (score >= 80) return "Excellent Performance";
  //   if (score >= 60) return "Great Attempt";
  //   if (score >= 40) return "Good Try";
  //   return "Keep Practicing";
  // }
  String get performanceTitle {
    if ((controller.result.value?.percentage ?? 0) >= 80)
      return "Excellent Performance";
    if ((controller.result.value?.percentage ?? 0) >= 80)
      return "Great Attempt";
    if ((controller.result.value?.percentage ?? 0) >= 80) return "Good Try";
    return "Keep Practicing";
  }

  // String get performanceMessage {
  //   if (score >= 80) return "Outstanding work. Keep this consistency going.";
  //   if (score >= 60) {
  //     return "Good progress. A little more practice will boost your score.";
  //   }
  //   if (score >= 40) return "You are improving. Focus more on accuracy.";
  //   return "Practice more and review mistakes carefully.";
  // }
  String get performanceMessage {
    if ((controller.result.value?.percentage ?? 0) >= 80)
      return "Outstanding work. Keep this consistency going.";
    if ((controller.result.value?.percentage ?? 0) >= 80) {
      return "Good progress. A little more practice will boost your score.";
    }
    if ((controller.result.value?.percentage ?? 0) >= 80)
      return "You are improving. Focus more on accuracy.";
    return "Practice more and review mistakes carefully.";
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xffF6F8F8),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          title: RSText(
            "Test Result",
            style: TStyle.f18_B.styleWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xff1B1B1B),
            ),
          ),
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.result.value == null) {
            return const Center(child: Text("No Result Found"));
          }

          return SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 20),
                    child: Column(
                      children: [
                        _topResultCard(),
                        const SizedBox(height: 16),
                        _rankCard(),
                        const SizedBox(height: 16),
                        _circularAnalyticsCard(),
                        const SizedBox(height: 16),
                        _quickStatsRow(),
                        const SizedBox(height: 16),
                        _summaryCard(),
                      ],
                    ),
                  ),
                ),
                _bottomButtons(),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _topResultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [RSColor.cbtNewPrimary, RSColor.cbtGreenAccent.withOpacity(0.90)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: RSColor.cbtTeal.withOpacity(0.22),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 112,
            width: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.16),
              border: Border.all(
                color: Colors.white.withOpacity(0.28),
                width: 2,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RSText(
                    "${controller.result.value?.percentage.toStringAsFixed(0) ?? 0}%",
                    style: TStyle.f18_B.styleWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  RSText(
                    "Your Score",
                    style: TStyle.f12_M.styleWith(
                      color: Colors.white.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          RSText(
            performanceTitle,
            style: TStyle.f18_B.styleWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          RSText(
            performanceMessage,
            style: TStyle.f12_M.styleWith(
              color: Colors.white.withOpacity(0.92),
            ),
            textAlign: TextAlign.center,
            maxLine: 3,
          ),
        ],
      ),
    );
  }

  Widget _rankCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: const Color(0xffFFF4D9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Color(0xffE6A700),
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  "Your Rank",
                  style: TStyle.f12_M.styleWith(
                    color: const Color(0xff6B7280),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                RSText(
                  //"#$rank",
                  "#1",
                  style: TStyle.f18_B.styleWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xff1B1B1B),
                  ),
                ),
                const SizedBox(height: 2),
                RSText(
                  // "Out of $totalStudents students",
                  "Out of 10 students",
                  style: TStyle.f12_M.styleWith(
                    color: Colors.black.withOpacity(0.65),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: RSColor.cbtTeal.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                RSText(
                  "${percentile.toStringAsFixed(1)}%",
                  style: TStyle.f14_B.styleWith(
                    color: RSColor.cbtTeal,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                RSText(
                  "Percentile",
                  style: TStyle.f12_M.styleWith(
                    color: RSColor.cbtTeal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circularAnalyticsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: RSText(
                  "Attempt Analysis",
                  style: TStyle.f16_B.styleWith(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff1B1B1B),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Center(
                  child: SizedBox(
                    height: 180,
                    width: 180,
                    child: CustomPaint(
                      painter: ResultDonutPainter(
                        correct: controller.result.value?.correctAnswers ?? 0,
                        wrong: controller.result.value?.wrongAnswers ?? 0,
                        skipped:
                            ((controller.result.value?.totalQuestions ?? 0) -
                            (controller.result.value?.attemptedQuestions ?? 0)),
                        total: totalQuestions,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RSText(
                              "$attempted",
                              style: TStyle.f18_B.styleWith(
                                fontWeight: FontWeight.w800,
                                color: const Color(0xff1B1B1B),
                              ),
                            ),
                            const SizedBox(height: 4),
                            RSText(
                              "Attempted",
                              style: TStyle.f12_M.styleWith(
                                color: const Color(0xff6B7280),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                // child: Column(
                //   children: [
                //     _legendTile(
                //       color: const Color(0xff1FA971),
                //       title: "Correct",
                //       // value: correctAnswers.toString(),
                //       value: correctAnswers.toString(),
                //     ),
                //     const SizedBox(height: 10),
                //     _legendTile(
                //       color: const Color(0xffE05151),
                //       title: "Wrong",
                //       value: wrongAnswers.toString(),
                //     ),
                //     const SizedBox(height: 10),
                //     _legendTile(
                //       color: const Color(0xffF0A12B),
                //       title: "Skipped",
                //       value: skippedAnswers.toString(),
                //     ),
                //     const SizedBox(height: 10),
                //     _legendTile(
                //       color: RSColor.cbtTeal,
                //       title: "Accuracy",
                //       value: "${accuracy.toStringAsFixed(1)}%",
                //     ),
                //   ],
                // ),
                child: Column(
                  children: [
                    _legendTile(
                      color: const Color(0xff1FA971),
                      title: "Correct",
                      value: "${controller.result.value?.correctAnswers ?? 0}",
                    ),
                    const SizedBox(height: 10),
                    _legendTile(
                      color: const Color(0xffE05151),
                      title: "Wrong",
                      value: "${controller.result.value?.wrongAnswers ?? 0}",
                    ),
                    const SizedBox(height: 10),
                    _legendTile(
                      color: const Color(0xffF0A12B),
                      title: "Skipped",
                      value:
                          "${(controller.result.value?.totalQuestions ?? 0) - (controller.result.value?.attemptedQuestions ?? 0)}",
                    ),
                    const SizedBox(height: 10),
                    _legendTile(
                      color: Colors.deepOrange,
                      title: "Negative",
                      value:
                      "${controller.result.value?.negativeMarks.toStringAsFixed(2) ?? "0.00"}",
                    ),
                    const SizedBox(height: 10),
                    _legendTile(
                      color: RSColor.cbtTeal,
                      title: "Accuracy",
                      value:
                      "${(((controller.result.value?.correctAnswers ?? 0) / ((controller.result.value?.attemptedQuestions ?? 0) == 0 ? 1 : (controller.result.value?.attemptedQuestions ?? 1))) * 100).toStringAsFixed(1)}%",
                    ),

                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _smallStatCard(
            title: "Total",
            value: totalQuestions.toString(),
            icon: Icons.quiz_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _smallStatCard(
            title: "Attempted",
            value: attempted.toString(),
            icon: Icons.checklist_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _smallStatCard(
            title: "Rank",
            //value: "#$rank",
            //controller.result.value?.rank (coming from Api)
            value: "1",
            icon: Icons.workspace_premium_rounded,
          ),
        ),
      ],
    );
  }

  Widget _summaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      // child: Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: [
      //     RSText(
      //       "Performance Summary",
      //       style: TStyle.f16_B.styleWith(
      //         fontWeight: FontWeight.w700,
      //         color: const Color(0xff1B1B1B),
      //       ),
      //     ),
      //     const SizedBox(height: 12),
      //     // _bulletPoint("Your rank is #$rank out of $totalStudents students."),
      //     _bulletPoint("Your rank is #1 out of 10 students."),
      //     _bulletPoint(
      //       accuracy >= 70
      //           ? "Your accuracy is strong. Keep maintaining this level."
      //           : "Focus more on accuracy to reduce wrong answers.",
      //     ),
      //     _bulletPoint(
      //       skippedAnswers > 0
      //           ? "You skipped some questions. Work on time management."
      //           : "Great job attempting all questions.",
      //     ),
      //   ],
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSText(
            "Performance Summary",
            style: TStyle.f16_B.styleWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xff1B1B1B),
            ),
          ),
          const SizedBox(height: 12),

          _bulletPoint("Your rank is #1 out of 10 students."),

          _bulletPoint(
            (((controller.result.value?.correctAnswers ?? 0) /
                            ((controller.result.value?.attemptedQuestions ??
                                        0) ==
                                    0
                                ? 1
                                : (controller
                                          .result
                                          .value
                                          ?.attemptedQuestions ??
                                      1))) *
                        100) >=
                    70
                ? "Your accuracy is strong. Keep maintaining this level."
                : "Focus more on accuracy to reduce wrong answers.",
          ),

          _bulletPoint(
            ((controller.result.value?.totalQuestions ?? 0) -
                        (controller.result.value?.attemptedQuestions ?? 0)) >
                    0
                ? "You skipped some questions. Work on time management."
                : "Great job attempting all questions.",
          ),
        ],
      ),
    );
  }

  Widget _bottomButtons() {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    // Get.back();
                    Get.toNamed(Routes.SOLUTION_VIEW);
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xffEEF7F7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: RSColor.cbtTeal.withOpacity(0.15),
                      ),
                    ),
                    child: Center(
                      child: RSText(
                        "Review Answers",
                        style: TStyle.f14_B.styleWith(
                          fontWeight: FontWeight.w700,
                          color: RSColor.cbtTeal,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  // onTap: () {
                  //   Get.back();
                  // },
                  onTap: () {
                    Get.offNamed(
                      Routes.INSTRUCTION,
                      arguments: {
                        "testId": controller.result.value?.testId,
                      },
                    );
                  },

                  borderRadius: BorderRadius.circular(16),

                  // child: Container(
                  //   height: 52,
                  //   decoration: BoxDecoration(
                  //     color: RSColor.cbtTeal,
                  //     borderRadius: BorderRadius.circular(16),
                  //   ),
                  //   child: Center(
                  //     child: RSText(
                  //       "Re-Attempt",
                  //       style: TStyle.f14_B.styleWith(
                  //         fontWeight: FontWeight.w700,
                  //         color: Colors.white,
                  //       ),
                  //     ),
                  //   ),
                  // ),

                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: RSColor.cbtNewPrimary.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: RSText(
                        "Re-Attempt (${controller.result.value?.reAttemptedCount ?? 0})",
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
          const SizedBox(height: 10),
          InkWell(
            // onTap: () {
            //   Get.until((route) => route.isFirst);
            // },
            onTap: () {
              Get.offAllNamed(Routes.DASHBOARD);
            },

            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 52,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xff1B1B1B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: RSText(
                  "Go Home",
                  style: TStyle.f14_B.styleWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallStatCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: RSColor.cbtTeal, size: 22),
          const SizedBox(height: 8),
          RSText(
            value,
            style: TStyle.f16_B.styleWith(
              fontWeight: FontWeight.w800,
              color: const Color(0xff1B1B1B),
            ),
          ),
          const SizedBox(height: 4),
          RSText(
            title,
            textAlign: TextAlign.center,
            style: TStyle.f12_M.styleWith(
              color: const Color(0xff6B7280),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _legendTile({
    required Color color,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            height: 12,
            width: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RSText(
              title,
              style: TStyle.f12_M.styleWith(
                color: const Color(0xff1B1B1B),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          RSText(
            value,
            style: TStyle.f14_B.styleWith(
              color: color,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            height: 8,
            width: 8,
            decoration: BoxDecoration(
              color: RSColor.cbtNewPrimary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RSText(
              text,
              style: TStyle.f12_M.styleWith(color: const Color(0xff4B5563)),
              maxLine: 3,
            ),
          ),
        ],
      ),
    );
  }
}

class ResultDonutPainter extends CustomPainter {
  final int correct;
  final int wrong;
  final int skipped;
  final int total;

  ResultDonutPainter({
    required this.correct,
    required this.wrong,
    required this.skipped,
    required this.total,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double strokeWidth = 16;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (math.min(size.width, size.height) / 2) - strokeWidth;
    final Rect rect = Rect.fromCircle(center: center, radius: radius);

    final Paint basePaint = Paint()
      ..color = const Color(0xffE8EEF0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final Paint correctPaint = Paint()
      ..color = const Color(0xff1FA971)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final Paint wrongPaint = Paint()
      ..color = const Color(0xffE05151)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final Paint skippedPaint = Paint()
      ..color = const Color(0xffF0A12B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, -math.pi / 2, math.pi * 2, false, basePaint);

    if (total <= 0) return;

    final double gap = 0.06;
    final double correctSweep = ((correct / total) * math.pi * 2).clamp(
      0.0,
      math.pi * 2,
    );
    final double wrongSweep = ((wrong / total) * math.pi * 2).clamp(
      0.0,
      math.pi * 2,
    );
    final double skippedSweep = ((skipped / total) * math.pi * 2).clamp(
      0.0,
      math.pi * 2,
    );

    double startAngle = -math.pi / 2;

    if (correct > 0) {
      final sweep = correctSweep - gap;
      if (sweep > 0) {
        canvas.drawArc(rect, startAngle, sweep, false, correctPaint);
      }
      startAngle += correctSweep;
    }

    if (wrong > 0) {
      final sweep = wrongSweep - gap;
      if (sweep > 0) {
        canvas.drawArc(rect, startAngle, sweep, false, wrongPaint);
      }
      startAngle += wrongSweep;
    }

    if (skipped > 0) {
      final sweep = skippedSweep - gap;
      if (sweep > 0) {
        canvas.drawArc(rect, startAngle, sweep, false, skippedPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant ResultDonutPainter oldDelegate) {
    return oldDelegate.correct != correct ||
        oldDelegate.wrong != wrong ||
        oldDelegate.skipped != skipped ||
        oldDelegate.total != total;
  }
}
