import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rank_crackers/Screen/Dashboard/home_page/Controller.dart';
import 'package:rank_crackers/Screen/Dashboard/pyq_test/pyq_mock_view.dart';
import 'package:rank_crackers/Screen/Dashboard/unlock_class/unlock_class_view.dart';
import 'package:rank_crackers/Screen/Dashboard/upcoming_exam/upcoming_exam_view.dart';
import 'package:rank_crackers/Screen/Dashboard/upcoming_vacancy/upcoming_vacancy_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../app_route/app_pages.dart';
import '../../../constants/rs_c.dart';
import '../../../db/cache/preference_handler.dart';
import '../../../widget/rs_t_i_b.dart';
import '../../../widget/styles/rs_style.dart';
import '../../Profile/Profile_view.dart';
import '../../notification/notification_controller.dart';
import '../../notification/notification_view.dart';
import '../common_page/analysis/analysis_view.dart';
import '../mock_test/category_page/category_view.dart';

class dashboard_view extends StatelessWidget {
  const dashboard_view({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
          return const DashboardMobileView();
        }
    );
  }
}

class DashboardMobileView extends StatefulWidget {
  const DashboardMobileView({super.key});

  @override
  State<DashboardMobileView> createState() => _DashboardMobileViewState();
}

class _DashboardMobileViewState extends State<DashboardMobileView> {
  final Dashboard_Controller controller = Get.find<Dashboard_Controller>();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  // final ValueNotifier<File?> profileImageNotifier = ValueNotifier<File?>(null);
  final ValueNotifier<Uint8List?> profileImageNotifier =
      ValueNotifier<Uint8List?>(null);
  final ImagePicker _picker = ImagePicker();
  int _currentBannerIndex = 0;

  final TextEditingController nameController = TextEditingController(
    text: "ABCD",
  );
  final TextEditingController emailController = TextEditingController(
    text: "abcd123@gmail.com",
  );
  final TextEditingController phoneController = TextEditingController(
    text: "+91 6200003432",
  );

  String selectedEducation = "Post Graduation";

  final List<String> educationList = const [
    "10th",
    "12th",
    "Diploma",
    "Graduation",
    "Post Graduation",
    "PHD",
    "Other",
  ];

  final List<Map<String, String>> bannerItems = const [
    {
      "image": "assets/Images/Advertisement1.jpg",
      "title": "Start Mock Test",
      "subtitle": "Boost your preparation",
    },
    {
      "image": "assets/Images/Advertisement2.png",
      "title": "Track Performance",
      "subtitle": "Analyze your weak areas",
    },
    {
      "image": "assets/Images/Advertisement3.png",
      "title": "Boost Your Rank",
      "subtitle": "Smart practice + consistency = top rank",
    },
    {
      "image": "assets/Images/Advertisement4.png",
      "title": "Latest Job Updates",
      "subtitle":
          "Stay updated with upcoming vacancies and never miss an opportunity",
    },
    {
      "image": "assets/Images/Advertisement5.png",
      "title": "Upcoming Exams Alert",
      "subtitle": "Prepare on time and stay ahead in every exam",
    },
  ];

  final List<Map<String, String>> gridItems = const [
    {"image": "assets/Icons/mock.png", "title": "Mock Test"},
    {"image": "assets/Icons/pre_mock.png", "title": "Previous Years Questions"},
    {"image": "assets/Icons/exams.png", "title": "Upcoming Exams"},
    {"image": "assets/Icons/job.png", "title": "Upcoming Vacancy"},
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (controller.currentIndex.value != 0) {
          controller.currentIndex.value = 0;
          return false;
        }

        return true;
      },
      child: Scaffold(
        key: scaffoldKey,
        drawer: _buildPremiumDrawer(),
        backgroundColor: RSColor.white.withOpacity(.95),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: AppBar(
            backgroundColor: RSColor.cbtTeal.withOpacity(0.1),
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            title: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Image.asset("assets/Images/logo2.png", height: 45),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 10, top: 6, bottom: 6),
              child: _circleIconButton(
                icon: Icons.menu,
                onTap: () => scaffoldKey.currentState?.openDrawer(),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10, top: 6, bottom: 6),
                child: _buildNotificationButton(),
              ),
            ],
          ),
        ),

        body: Obx(() {
          if (controller.isLoading.value) {
            return _buildDashboardShimmer();
          }

          switch (controller.currentIndex.value) {
            case 0:
              return _buildHomeBody();
            case 1:
              return const CategoryView();
            case 2:
              return const PerformanceAnalysisView();
            case 3:
              return const TestSeriesView();
            default:
              return _buildHomeBody();
          }
        }),

        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            backgroundColor: RSColor.white,
            selectedItemColor: RSColor.cbtTeal,
            unselectedItemColor: RSColor.cbtGrey,
            elevation: 2,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              controller.currentIndex.value = index;
              controller.isAppbar.value = true;
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.library_books_outlined),
                label: 'Test',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.analytics_rounded),
                label: 'Analysis',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.lock_open),
                label: 'Unlock',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: onTap,
        child: Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(icon, color: const Color(0xff10808C), size: 22),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationButton() {
    final notificationController = Get.put(NotificationController());

    // final notificationController = Get.find<NotificationController>();

    return Obx(() {
      return InkWell(
        onTap: () {
          notificationController.markAllAsRead();
          Get.to(
            const NotificationsView(),
            transition: Transition.rightToLeft,
            duration: const Duration(milliseconds: 350),
          );
        },
        borderRadius: BorderRadius.circular(50),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            _circleIconButton(
              icon: Icons.notifications_active_rounded,
              onTap: () {
                notificationController.markAllAsRead();
                Get.to(
                  const NotificationsView(),
                  transition: Transition.rightToLeft,
                  duration: const Duration(milliseconds: 350),
                );
              },
            ),
            if (notificationController.unreadCount.value > 0)
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "${notificationController.unreadCount.value}",
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }


  Widget _buildHomeBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: CarouselSlider.builder(
              itemCount: bannerItems.length,
              itemBuilder: (context, index, realIndex) {
                final item = bannerItems[index];
                return _adsBanner(
                  image: item["image"]!,
                  title: item["title"]!,
                  subtitle: item["subtitle"]!,
                );
              },
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.95,
                onPageChanged: (index, reason) {
                  setState(() => _currentBannerIndex = index);
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          AnimatedSmoothIndicator(
            activeIndex: _currentBannerIndex,
            count: bannerItems.length,
            effect: WormEffect(
              dotHeight: 8,
              dotWidth: 8,
              spacing: 6,
              dotColor: Colors.grey.shade400,
              activeDotColor: RSColor.cbtTeal,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            padding: const EdgeInsets.all(8),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: gridItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 12,
                childAspectRatio: 2,
              ),
              itemBuilder: (context, index) {
                final item = gridItems[index];
                return dashboardGridCard(
                  imagePath: item["image"]!,
                  title: item["title"]!,
                  onTap: () => _handleGridTap(item["title"]!),
                );
              },
            ),
          ),
          const SizedBox(height: 4),
          const FloatingAdWidget(),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: RSColor.cbtTeal.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.campaign_rounded, color: RSColor.cbtTeal),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: RSText(
                    "Premium updates, test offers and important exam alerts will appear here.",
                    style: TStyle.f12_M.styleWith(
                      color: Colors.black.withOpacity(0.70),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const FloatingAdWidget(),
        ],
      ),
    );
  }

  void _handleGridTap(String title) {
    controller.isAppbar.value = false;
    if (title == "Mock Test") {
      Get.toNamed(Routes.MOCK_TEST);
    } else if (title == "Previous Years Questions") {
      Get.toNamed(Routes.PYQ);
    } else if (title == "Upcoming Exams") {
      Get.to(
        () => const UpcomingExamView(),
        transition: Transition.rightToLeft,
        duration: const Duration(milliseconds: 300),
      );
    } else if (title == "Upcoming Vacancy") {
      Get.to(
        () => const UpcomingVacancyView(),
        transition: Transition.rightToLeft,
        duration: const Duration(milliseconds: 300),
      );
    }
  }

  Widget dashboardGridCard({
    required String imagePath,
    required String title,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            SizedBox(
              height: 50,
              width: 50,
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: RSText(
                title,
                maxLine: 3,
                overflow: TextOverflow.ellipsis,
                style: TStyle.f14_B.styleWith(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff1F1F1F),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardShimmer() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            children: [
              Container(
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              const SizedBox(height: 16),
              _shimmerCardRow(),
              const SizedBox(height: 12),
              _shimmerCardRow(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shimmerCardRow() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumDrawer() {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Obx(() {
              final p = controller.profile.value;

              return Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      RSColor.cbtTeal,
                      RSColor.cbtGreenAccent.withOpacity(0.75),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // _buildProfileAvatar(size: 78, iconSize: 32),
                    CircleAvatar(
                      radius: 39,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        color: RSColor.cbtTeal,
                        size: 36,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RSText(
                            p.name.isEmpty ? "User" : p.name,
                            maxLine: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TStyle.f16_B.styleWith(color: Colors.white),
                          ),
                          const SizedBox(height: 5),

                          RSText(
                            p.email.isEmpty ? "---" : p.email,
                            maxLine: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TStyle.f12_S.styleWith(color: Colors.white70),
                          ),
                          const SizedBox(height: 5),

                          RSText(
                            p.phone.isEmpty ? "---" : p.phone,
                            maxLine: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TStyle.f12_S.styleWith(color: Colors.white70),
                          ),
                          const SizedBox(height: 10),

                          InkWell(
                              onTap: () {
                                Get.back();
                                Get.toNamed(Routes.USER_PROFILE);
                              },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.14),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.22),
                                ),
                              ),
                              child: RSText(
                                "View Profile",
                                style: TStyle.f12_B.styleWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 12),

            _drawerItem(
              icon: Icons.home,
              title: "Home",
              onTap: () {
                Get.back();
                controller.currentIndex.value = 0;
              },
            ),

            _drawerItem(
              icon: Icons.library_books_outlined,
              title: "Test",
              onTap: () {
                Get.back();
                controller.currentIndex.value = 1;
              },
            ),

            _drawerItem(
              icon: Icons.analytics_rounded,
              title: "Analysis",
              onTap: () {
                Get.back();
                controller.currentIndex.value = 2;
              },
            ),

            _drawerItem(
              icon: Icons.lock_open,
              title: "Unlock",
              onTap: () {
                Get.back();
                controller.currentIndex.value = 3;
              },
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: RSText(
                    "Logout",
                    style: TStyle.f14_M.styleWith(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    controller.showLogoutDialog(
                      onConfirm: () async {
                        try {
                          await prefHandler.clearPref();
                          await prefHandler.setLogIn(false);
                          Get.offAllNamed(Routes.SPLASH);
                        } catch (e) {
                          await prefHandler.clearPref();
                          await prefHandler.setLogIn(false);
                          Get.offAllNamed(Routes.REGISTER);
                        }
                      },
                    );
                  },
                ),
              ),
            ),

            ListTile(
              leading: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 1, color: RSColor.cbtTeal),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 4, left: 3, right: 3),
                  child: Image.asset(
                    "assets/Images/logo2.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: RSText(
                  'Rank Crackers',
                  style: TStyle.f14_M.styleWith(
                    fontWeight: FontWeight.w600,
                    color: RSColor.cbtBlack.withOpacity(.8),
                  ),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'version 1.0.0',
                  style: TStyle.f12_M.styleWith(
                    fontWeight: FontWeight.w600,
                    color: RSColor.cbtBlack.withOpacity(.8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: RSColor.primaryColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: RSColor.primaryColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: RSText(
                  title,
                  style: TStyle.f14_M.styleWith(fontWeight: FontWeight.w600),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

}

Widget _adsBanner({required String image, String? title, String? subtitle}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        children: [
          Positioned.fill(child: Image.asset(image, fit: BoxFit.cover)),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),
            ),
          ),
          if (title != null)
            Positioned(
              left: 16,
              bottom: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RSText(
                    title,
                    style: TStyle.f18_B.styleWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    RSText(
                      subtitle,
                      style: TStyle.f12_M.styleWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    ),
  );
}

class FloatingAdWidget extends StatefulWidget {
  const FloatingAdWidget({super.key});

  @override
  State<FloatingAdWidget> createState() => _FloatingAdWidgetState();
}

class _FloatingAdWidgetState extends State<FloatingAdWidget>
    with SingleTickerProviderStateMixin {
  bool showAd = false;
  bool isVideo = false;
  Timer? _timer;

  late final AnimationController _animController;
  late final Animation<double> _scaleAnimation;

  final List<Map<String, String>> imageAds = [
    {
      "image":
          "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80",
      "title": "Mock Test Series",
      "subtitle": "Real exam pattern with smart ranking",
      "tag": "HOT",
    },
    {
      "image":
          "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1200&q=80",
      "title": "Railway Special Pack",
      "subtitle": "NTPC, Group D, ALP preparation",
      "tag": "NEW",
    },
    {
      "image":
          "https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?auto=format&fit=crop&w=1200&q=80",
      "title": "Banking Pro Tests",
      "subtitle": "IBPS, SBI, RBI exam practice",
      "tag": "TOP",
    },
  ];

  final List<Map<String, String>> videoAds = [
    {
      "image":
          "https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1200&q=80",
      "title": "Video Course",
      "subtitle": "Learn from expert teachers",
      "time": "00:15",
      "tag": "VIDEO",
    },
    {
      "image":
          "https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1200&q=80",
      "title": "Live Class",
      "subtitle": "Daily classes for exam preparation",
      "time": "00:20",
      "tag": "LIVE",
    },
  ];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutBack,
    );

    _showRandomAd();
    _startRandomAd();
  }

  void _showRandomAd() {
    final random = Random();
    final showVideo = random.nextBool();

    setState(() {
      showAd = true;
      isVideo = showVideo;
      selectedIndex = showVideo
          ? random.nextInt(videoAds.length)
          : random.nextInt(imageAds.length);
    });

    _animController.forward(from: 0);
  }

  void _startRandomAd() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 9), (_) {
      if (!mounted) return;
      _showRandomAd();
    });
  }

  void _closeAd() {
    setState(() {
      showAd = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!showAd) return const SizedBox.shrink();

    final size = MediaQuery.of(context).size;
    final bool isWeb = size.width >= 900;
    final bool isTablet = size.width >= 600 && size.width < 900;

    final adData = isVideo ? videoAds[selectedIndex] : imageAds[selectedIndex];

    final double width = isWeb
        ? 720
        : isTablet
        ? size.width * 0.78
        : size.width * 0.92;

    final double height = isWeb
        ? 250
        : isTablet
        ? 190
        : 165;

    return Align(
      alignment: isWeb ? Alignment.topRight : Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(
          top: isWeb ? 24 : 0,
          right: isWeb ? 28 : 0,
          left: isWeb ? 0 : 12,
          bottom: isWeb ? 0 : 18,
        ),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(isWeb ? 26 : 22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff10808C).withOpacity(0.22),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.14),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(isWeb ? 26 : 22),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          adData["image"] ?? "",
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xffEFFFF6),
                                    Color(0xffF5FFFD),
                                  ],
                                ),
                              ),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xff10808C),
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xff10808C),
                                    Color(0xff46A765),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.image_not_supported_outlined,
                                  color: Colors.white,
                                  size: 34,
                                ),
                              ),
                            );
                          },
                        ),

                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Colors.black.withOpacity(0.78),
                                Colors.black.withOpacity(0.38),
                                Colors.black.withOpacity(0.08),
                              ],
                            ),
                          ),
                        ),

                        Positioned(
                          left: isWeb ? 24 : 16,
                          top: isWeb ? 20 : 14,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isWeb ? 12 : 9,
                              vertical: isWeb ? 6 : 4,
                            ),
                            decoration: BoxDecoration(
                              color: isVideo
                                  ? Colors.deepPurple.withOpacity(0.94)
                                  : const Color(0xffFF4D4F).withOpacity(0.94),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.28),
                              ),
                            ),
                            child: Text(
                              adData["tag"] ?? "AD",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isWeb ? 11 : 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          left: isWeb ? 24 : 16,
                          right: isWeb ? 260 : 18,
                          bottom: isWeb ? 22 : 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                adData["title"] ?? "",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isWeb ? 24 : 17,
                                  fontWeight: FontWeight.w900,
                                  height: 1.1,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                adData["subtitle"] ?? "",
                                maxLines: isWeb ? 2 : 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.88),
                                  fontSize: isWeb ? 14 : 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 12),

                              if (isVideo)
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      size: isWeb ? 15 : 12,
                                      color: Colors.white.withOpacity(0.92),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      adData["time"] ?? "00:15",
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.92),
                                        fontSize: isWeb ? 13 : 10,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isWeb ? 16 : 12,
                                    vertical: isWeb ? 9 : 7,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xff10808C),
                                        Color(0xff46A765),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xff10808C,
                                        ).withOpacity(0.26),
                                        blurRadius: 12,
                                        offset: const Offset(0, 6),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    "Explore Now",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isWeb ? 13 : 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        if (isVideo)
                          Center(
                            child: Container(
                              height: isWeb ? 58 : 42,
                              width: isWeb ? 58 : 42,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.18),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.35),
                                ),
                              ),
                              child: Icon(
                                Icons.play_arrow_rounded,
                                color: Colors.white,
                                size: isWeb ? 38 : 28,
                              ),
                            ),
                          ),

                        if (isWeb)
                          Positioned(
                            right: 22,
                            top: 24,
                            bottom: 24,
                            child: Container(
                              width: 205,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.22),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isVideo
                                        ? Icons.play_circle_fill_rounded
                                        : Icons.workspace_premium_rounded,
                                    color: Colors.white,
                                    size: 42,
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    "RankCrackers",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Practice • Analyze • Improve",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.82),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  Positioned(
                    top: -9,
                    right: -9,
                    child: InkWell(
                      onTap: _closeAd,
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        height: isWeb ? 30 : 26,
                        width: isWeb ? 30 : 26,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.78),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.75),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.18),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.close_rounded,
                          size: isWeb ? 17 : 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
