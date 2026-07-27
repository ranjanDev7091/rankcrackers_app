import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../constants/rs_c.dart';
import '../../../../../widget/rs_t_i_b.dart';
import '../../../../../widget/styles/rs_style.dart';
import 'analysis_controller.dart';
import 'analysis_model.dart';

class PerformanceAnalysisView extends StatelessWidget {
  const PerformanceAnalysisView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TestAnalysisController());

    return Scaffold(
      backgroundColor: const Color(0xffF4F8FA).withOpacity(0.7),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final data = controller.analysis.value?.data;

        if (data == null) {
          return Center(
            child: RSText(
              "No performance data found",
              style: TStyle.f14_B?.styleWith(
                color: Colors.black54,
              ) ??
                  const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.getAnalysis,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildTopSummaryCard(data),
              const SizedBox(height: 16),
              _buildWeeklyChartCard(data),
              const SizedBox(height: 16),
              _buildMonthlyChartCard(data),
              const SizedBox(height: 16),
              _buildSubjectWiseCard(data),
              const SizedBox(height: 16),
              _buildInsightsCard(data),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildTopSummaryCard(TestAnalysisData data) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [
            Color(0xff10808C),
            Color(0xff46A765),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff10808C).withOpacity(.22),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSText(
            "Overall Performance",
            style: TStyle.f12_B?.styleWith(
              color: Colors.white70,
            ) ??
                const TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
          ),
          const SizedBox(height: 8),
          RSText(
            "Your Progress Overview",
            style: TStyle.f20_B?.styleWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ) ??
                const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _summaryMiniCard(
                  title: "Avg Score",
                  value: (data.averageScore ?? 0).toStringAsFixed(1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _summaryMiniCard(
                  title: "Tests",
                  value: (data.totalTests ?? 0).toString()
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _summaryMiniCard(
                  title: "Accuracy",
                  value: "${data.overallAccuracy ?? 0.toStringAsFixed(1)}%",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryMiniCard({
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.14),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          RSText(
            value,
            textAlign: TextAlign.center,
            style: TStyle.f18_B?.styleWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ) ??
                const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 4),
          RSText(
            title,
            textAlign: TextAlign.center,
            style: TStyle.f12_B?.styleWith(
              color: Colors.white70,
            ) ??
                const TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChartCard(TestAnalysisData data) {
    return _glassCard(
      title: "Weekly Performance",
      subtitle: "Last 7 days score trend",
      child: SizedBox(
        height: 260,
        child: LineChart(
          LineChartData(
            minY: 0,
            maxY: 100,
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 20,
              getDrawingHorizontalLine: (value) {
                return FlLine(
                  color: Colors.grey.withOpacity(.15),
                  strokeWidth: 1,
                );
              },
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  reservedSize: 32,
                  showTitles: true,
                  interval: 20,
                  getTitlesWidget: (value, meta) {
                    return RSText(
                      value.toInt().toString(),
                      style: TStyle.f10_B?.styleWith(
                        color: Colors.black54,
                      ) ??
                          const TextStyle(
                            fontSize: 10,
                            color: Colors.black54,
                          ),
                    );
                  },
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 || index >= (data.weeklyPerformance?.length ?? 0)) {
                      return const SizedBox();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: RSText(
                        data.weeklyPerformance![index].date ?? "",
                        style: TStyle.f10_B?.styleWith(
                          color: Colors.black54,
                        ) ??
                            const TextStyle(
                              fontSize: 10,
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    );
                  },
                ),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                isCurved: true,
                barWidth: 4,
                isStrokeCapRound: true,
                spots: List.generate(
                    data.weeklyPerformance?.length ?? 0,
                      (index) => FlSpot(
                    index.toDouble(),
                          data.weeklyPerformance![index].accuracy ?? 0

                  ),
                ),
                dotData: FlDotData(
                  show: true,
                  getDotPainter: (spot, percent, bar, index) {
                    return FlDotCirclePainter(
                      radius: 4,
                      color: const Color(0xff10808C),
                      strokeWidth: 2,
                      strokeColor: Colors.white,
                    );
                  },
                ),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xff10808C).withOpacity(.28),
                      const Color(0xff46A765).withOpacity(.05),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff10808C),
                    Color(0xff46A765),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMonthlyChartCard(TestAnalysisData data) {
    return _glassCard(
      title: "Monthly Performance",
      subtitle: "Month-wise average score",
      child: SizedBox(
        height: 280,
        child: BarChart(
          BarChartData(
            minY: 0,
            maxY: 100,
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 20,
              getDrawingHorizontalLine: (value) {
                return FlLine(
                  color: Colors.grey.withOpacity(.15),
                  strokeWidth: 1,
                );
              },
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  reservedSize: 32,
                  showTitles: true,
                  interval: 20,
                  getTitlesWidget: (value, meta) {
                    return RSText(
                      value.toInt().toString(),
                      style: TStyle.f10_B?.styleWith(
                        color: Colors.black54,
                      ) ??
                          const TextStyle(
                            fontSize: 10,
                            color: Colors.black54,
                          ),
                    );
                  },
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 || index >= (data.monthlyReport?.length ?? 0)) {
                      return const SizedBox();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: RSText(
                        data.monthlyReport![index].month ?? "",
                        style: TStyle.f10_B?.styleWith(
                          color: Colors.black54,
                        ) ??
                            const TextStyle(
                              fontSize: 10,
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    );
                  },
                ),
              ),
            ),
            barGroups: List.generate(
              (data.monthlyReport ?? []).length,
                  (index) {
                final item = data.monthlyReport![index];
                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: item.accuracy ?? 0,
                      width: 18,
                      borderRadius: BorderRadius.circular(8),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xff10808C),
                          Color(0xff46A765),
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubjectWiseCard(TestAnalysisData data) {
    return _glassCard(
      title: "Subject-wise Performance",
      subtitle: "Accuracy and average score by subject",
      child: Column(
        children: List.generate(
          (data.subjectAnalysis ?? []).length,
              (index) {
                final subjects = data.subjectAnalysis ?? [];
                final item = subjects[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: RSText(
                        item.subjectTitle ?? "",
                          style: TStyle.f14_B?.styleWith(
                            color: Colors.black87,
                            fontWeight: FontWeight.w700,
                          ) ??
                              const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                      RSText(
                      "${(item.accuracy ?? 0).toStringAsFixed(1)}%",
                        style: TStyle.f12_B?.styleWith(
                          color: RSColor.primary,
                          fontWeight: FontWeight.w700,
                        ) ??
                            TextStyle(
                              fontSize: 12,
                              color: RSColor.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      height: 12,
                      width: double.infinity,
                      color: const Color(0xffE8EEF0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: ((item.accuracy ?? 0) / 100).clamp(0.0, 1.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xff10808C),
                                  Color(0xff46A765),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: RSText(
                          "Avg Score: ${(item.correctAnswers ?? 0).toDouble()}",
                          style: TStyle.f12_B?.styleWith(
                            color: Colors.grey.shade700,
                          ) ??
                              TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade700,
                              ),
                        ),
                      ),
                      RSText(
                        "Tests: ${item.totalQuestions ?? 0}",
                        style: TStyle.f12_B?.styleWith(
                          color: Colors.grey.shade700,
                        ) ??
                            TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInsightsCard(TestAnalysisData data) {
    return _glassCard(
      title: "Performance Insights",
      subtitle: "Quick understanding of your progress",
      child: Column(
        children: [
          _insightTile(
            icon: Icons.trending_up_rounded,
            title: "Strong Area",
            value: data.strongestSubject ?? "--",
          ),
          const SizedBox(height: 12),
          _insightTile(
            icon: Icons.warning_amber_rounded,
            title: "Needs Improvement",
            value: data.weakestSubject ?? "--",
          ),
          const SizedBox(height: 12),
          _insightTile(
            icon: Icons.track_changes_rounded,
            title: "Recommendation",
            value: data.recommendation ?? "--",
          ),
        ],
      ),
    );
  }

  Widget _insightTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffF7FAFB),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: const Color(0xffEAF4F5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: RSColor.cbtTeal ,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  title,
                  style: TStyle.f12_B?.styleWith(
                    color: Colors.grey.shade600,
                  ) ??
                      TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                ),
                const SizedBox(height: 4),
                RSText(
                  value,
                  style: TStyle.f14_B?.styleWith(
                    color: Colors.black87,
                    fontWeight: FontWeight.w700,
                  ) ??
                      const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _glassCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: RSColor.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: RSColor.cbtBlack.withOpacity(.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSText(
            title,
            style: TStyle.f18_B?.styleWith(
              color: Colors.black87,
              fontWeight: FontWeight.w800,
            ) ??
                const TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 4),
          RSText(
            subtitle,
            style: TStyle.f12_B?.styleWith(
              color: Colors.grey.shade700,
            ) ??
                TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                ),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}
