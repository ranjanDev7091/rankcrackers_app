import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import '../../home_page/Controller.dart';
import 'olympiad_home_controller.dart';

class OlympiadView extends StatefulWidget {
  const OlympiadView({super.key});

  @override
  State<OlympiadView> createState() => _OlympiadViewState();
}

class _OlympiadViewState extends State<OlympiadView> {
  final OlympiadController controller = Get.put(OlympiadController());

  @override
  Widget build(BuildContext context) {
    final appbarController = Get.find<Dashboard_Controller>();

    return Scaffold(
      backgroundColor: const Color(0xffF8FBFA),
      appBar: PreferredSize(
        preferredSize: Size(Get.width, 50),
        child: Obx(() => appbarController.isAppbar.value
            ? const SizedBox()
            : AppBar(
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
            "Olympiad",
            style: PjsStyle.f18_B.styleWith(
              fontWeight: FontWeight.w700,
              color: RSColor.cbtBlack,
            ),
          ),
        ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBanner(),
              const SizedBox(height: 24),

              _sectionTitle("Ongoing Olympiads"),
              const SizedBox(height: 12),
              _buildOngoingCard(),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _sectionTitle("Upcoming Olympiads"),
                  InkWell(
                    onTap: () {},
                    child: RSText(
                      "View All >",
                      style: PjsStyle.f12_B.styleWith(color: RSColor.cbtTeal),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 12),
              _buildUpcomingCard(),

              const SizedBox(height: 24),

              _sectionTitle("Completed Olympiads"),
              const SizedBox(height: 12),
              _buildCompletedCard(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return RSText(
      title,
      style: PjsStyle.f16_B.styleWith(color: const Color(0xff212121)),
    );
  }


// 1. OLYMPIAD HOME TOP BANNER (Left Text/Button + Right Student Image)
  Widget _buildTopBanner() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xff00363A), Color(0xff00796B)], // Teal gradient
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Stack(
        children: [
          // Left Content (Text and Action)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 130, 16), // Right side image ke liye space
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                    "OLYMPIAD 2026",
                    style: PjsStyle.f10_M.styleWith(color: Colors.amber, fontWeight: FontWeight.bold)
                ),
                const SizedBox(height: 6),
                RSText(
                    "Challenge Your\nKnowledge",maxLine: 2,
                    style: PjsStyle.f18_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold, )
                ),
                const SizedBox(height: 6),
                RSText(
                    "Learn • Compete • Achieve",
                    style: PjsStyle.f10_M.styleWith(color: Colors.white.withOpacity(0.9))
                ),
                const SizedBox(height: 12),

                // Test Your Skills pill button
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.emoji_events, color: Colors.amber, size: 14),
                      const SizedBox(width: 6),
                      RSText(
                          "Test Your Skills",
                          style: PjsStyle.f10_M.styleWith(color: Colors.white, fontWeight: FontWeight.bold)
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          // Right Side Student Studying Image
          Positioned(
            right: 0,
            bottom: -40,
            top: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
              child: Image.asset(
                'assets/Images/girl_reading.png',
                width:200,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 110,
                    alignment: Alignment.center,
                    child: const Icon(Icons.school_rounded, color: Colors.white54, size: 40),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
  // 2. ONGOING CARD
  Widget _buildOngoingCard() {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: RSColor.cbtTeal, width: 1.2),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
          ]
      ),
      child: Column(
        children: [
          Container(
            height: 4,
            width: double.infinity,
            color: Colors.amber,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 8, width: 8,
                          decoration: BoxDecoration(color: RSColor.cbtTeal, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        RSText("START NOW", style: PjsStyle.f10_M.styleWith(color: RSColor.cbtTeal, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.calculate_outlined, size: 20, color: Colors.blueGrey),
                    )
                  ],
                ),
                const SizedBox(height: 4),
                RSText("Mathematics Olympiad", style: PjsStyle.f16_B.styleWith(color: const Color(0xff0D47A1))),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Colors.grey.shade600),
                    const SizedBox(width: 4),
                    RSText("Today • 10:00 AM - 10:00 PM", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
                  ],
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(color: Color(0xffE0E0E0), thickness: 1),
                ),

                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText("Questions", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
                        RSText("25", style: PjsStyle.f14_B.styleWith(color: RSColor.cbtBlack)),
                      ],
                    ),
                    Container(height: 24, width: 1, color: Colors.grey.shade300, margin: const EdgeInsets.symmetric(horizontal: 16)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText("Duration", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
                        RSText("20 Minutes", style: PjsStyle.f14_B.styleWith(color: RSColor.cbtBlack)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                InkWell(
                  onTap: () {
                    Get.toNamed(Routes.OLYMPIAD_INSTRUCTIONS);
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: double.infinity,
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xff00363A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RSText("Start Olympiad", style: PjsStyle.f14_B.styleWith(color: Colors.white)),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // 3. UPCOMING CARD
  Widget _buildUpcomingCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 50, width: 50,
                decoration: BoxDecoration(color: RSColor.cbtTeal.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Icon(Icons.science, color: RSColor.cbtTeal, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(6)),
                      child: RSText("UPCOMING", style: PjsStyle.f10_M.styleWith(fontWeight: FontWeight.bold, color: Colors.black54)),
                    ),
                    const SizedBox(height: 6),
                    RSText("Science Olympiad", style: PjsStyle.f16_B.styleWith(color: const Color(0xff0D47A1))),
                    RSText("Class 6", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey.shade600),
                        const SizedBox(width: 4),
                        RSText("15 September 2026", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.timer_outlined, size: 14, color: Colors.grey.shade600),
                        const SizedBox(width: 4),
                        RSText("20 Questions • 20 Mins", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () {
              Get.toNamed(Routes.OLYMPIAD_DETAILS);
            },
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: double.infinity,
              height: 45,
              decoration: BoxDecoration(
                color: RSColor.cbtTeal.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RSText("Participate Now", style: PjsStyle.f14_B.styleWith(color: RSColor.cbtTeal)),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: RSColor.cbtTeal, size: 16),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  // 4. COMPLETED CARD
  Widget _buildCompletedCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            height: 40, width: 40,
            decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
            child: const Icon(Icons.check_circle_outline, color: Colors.grey),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText("Science Olympiad", style: PjsStyle.f14_B.styleWith(color: RSColor.cbtBlack)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                      child: RSText("Score: 17/20", style: PjsStyle.f10_M.styleWith(color: Colors.black54)),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                      child: RSText("Rank: #124", style: PjsStyle.f10_M.styleWith(color: Colors.black54)),
                    ),
                  ],
                )
              ],
            ),
          ),
          RSText("Result >", style: PjsStyle.f12_B.styleWith(color: RSColor.cbtTeal)),
        ],
      ),
    );
  }
}