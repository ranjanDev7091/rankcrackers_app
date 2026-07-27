import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../../../../constants/rs_c.dart';
import '../../../../../widget/rs_t_i_b.dart';
import '../../../../../widget/styles/rs_style.dart';

class TestSeriesView extends StatefulWidget {
  const TestSeriesView({super.key});

  @override
  State<TestSeriesView> createState() => _PremiumTestSeriesViewState();
}

class _PremiumTestSeriesViewState extends State<TestSeriesView> {
  late Razorpay _razorpay;

  bool isLoading = false;
  int? payingIndex;

  String selectedMainCategory = "All";
  String selectedSubCategory = "All";

  final List<String> mainCategories = [
    "All",
    "UPSC",
    "SSC",
    "Banking",
    "Railway",
    "Bihar Police",
    "State PCS",
  ];

  final Map<String, List<String>> subCategoryMap = {
    "UPSC": ["All", "Prelims", "Mains", "CSAT", "Optional"],
    "SSC": ["All", "CGL", "GD", "CHSL", "MTS", "CPO", "Steno"],
    "Banking": ["All", "SBI PO", "SBI Clerk", "IBPS PO", "IBPS Clerk", "RRB PO"],
    "Railway": ["All", "Group D", "NTPC", "ALP", "Technician"],
    "Bihar Police": ["All", "Constable", "SI", "Driver"],
    "State PCS": ["All", "UP PCS", "BPSC", "MPPSC", "JPSC"],
  };

  final List<Map<String, dynamic>> testSeries = [
    {
      "id": "ts_001",
      "title": "SSC CGL Full Test Series",
      "category": "SSC",
      "subCategory": "CGL",
      "banner":
      "https://images.unsplash.com/photo-1455390582262-044cdead277a?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 35,
      "validity": "180 Days",
      "price": 99,
      "oldPrice": 299,
      "rating": "4.8",
      "attemptedBy": "18.2k",
      "description":
      "Full length mock tests with solutions, rank analysis and performance insights.",
      "isPurchased": false,
    },
    {
      "id": "ts_002",
      "title": "SSC GD Practice Pack",
      "category": "SSC",
      "subCategory": "GD",
      "banner":
      "https://images.unsplash.com/photo-1509228468518-180dd4864904?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 24,
      "validity": "150 Days",
      "price": 79,
      "oldPrice": 249,
      "rating": "4.7",
      "attemptedBy": "11.4k",
      "description":
      "Exam-level GD mocks with full explanations and score analysis.",
      "isPurchased": false,
    },
    {
      "id": "ts_003",
      "title": "SSC CHSL Premium Tests",
      "category": "SSC",
      "subCategory": "CHSL",
      "banner":
      "https://images.unsplash.com/photo-1513258496099-48168024aec0?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 22,
      "validity": "150 Days",
      "price": 89,
      "oldPrice": 269,
      "rating": "4.6",
      "attemptedBy": "9.8k",
      "description":
      "CHSL targeted test series with detailed solutions and analytics.",
      "isPurchased": false,
    },
    {
      "id": "ts_004",
      "title": "UPSC Prelims Mock Pack",
      "category": "UPSC",
      "subCategory": "Prelims",
      "banner":
      "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 30,
      "validity": "365 Days",
      "price": 199,
      "oldPrice": 499,
      "rating": "4.9",
      "attemptedBy": "21.3k",
      "description":
      "High-quality UPSC prelims mocks with deep performance review.",
      "isPurchased": false,
    },
    {
      "id": "ts_005",
      "title": "IBPS PO Complete Test Series",
      "category": "Banking",
      "subCategory": "IBPS PO",
      "banner":
      "https://images.unsplash.com/photo-1521791136064-7986c2920216?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 32,
      "validity": "365 Days",
      "price": 149,
      "oldPrice": 399,
      "rating": "4.8",
      "attemptedBy": "14.2k",
      "description":
      "Prelims + mains level test pack with smart analytics and reports.",
      "isPurchased": false,
    },
    {
      "id": "ts_006",
      "title": "Railway NTPC Mega Test Pack",
      "category": "Railway",
      "subCategory": "NTPC",
      "banner":
      "https://images.unsplash.com/photo-1473448912268-2022ce9509d8?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 28,
      "validity": "240 Days",
      "price": 119,
      "oldPrice": 349,
      "rating": "4.7",
      "attemptedBy": "10.7k",
      "description":
      "NTPC exam focused mocks with section reports and full analysis.",
      "isPurchased": false,
    },
    {
      "id": "ts_007",
      "title": "Bihar Police Constable Test Series",
      "category": "Bihar Police",
      "subCategory": "Constable",
      "banner":
      "https://images.unsplash.com/photo-1588072432836-e10032774350?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 20,
      "validity": "180 Days",
      "price": 89,
      "oldPrice": 259,
      "rating": "4.6",
      "attemptedBy": "8.6k",
      "description":
      "Bihar Police constable mocks with solutions and topic analysis.",
      "isPurchased": false,
    },
    {
      "id": "ts_008",
      "title": "BPSC Prelims Test Pack",
      "category": "State PCS",
      "subCategory": "BPSC",
      "banner":
      "https://images.unsplash.com/photo-1434030216411-0b793f4b4173?q=80&w=1200&auto=format&fit=crop",
      "testsCount": 26,
      "validity": "300 Days",
      "price": 159,
      "oldPrice": 429,
      "rating": "4.8",
      "attemptedBy": "13.1k",
      "description":
      "BPSC prelims test pack with rank prediction and detailed reports.",
      "isPurchased": false,
    },
  ];

  List<Map<String, dynamic>> get filteredList {
    return testSeries.where((item) {
      final bool mainMatch = selectedMainCategory == "All"
          ? true
          : item["category"] == selectedMainCategory;

      final bool subMatch = selectedSubCategory == "All"
          ? true
          : item["subCategory"] == selectedSubCategory;

      return mainMatch && subMatch;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onPaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onPaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _onExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  Future<void> _buyNow(String packageId) async {
    final int originalIndex =
    testSeries.indexWhere((e) => e["id"].toString() == packageId);

    if (originalIndex == -1) return;

    final item = testSeries[originalIndex];

    setState(() {
      isLoading = true;
      payingIndex = originalIndex;
    });

    try {
      final orderResponse = await _createOrderOnServer(
        packageId: item["id"].toString(),
        amountInRupees: item["price"] as int,
      );

      final String orderId = orderResponse["order_id"].toString();
      final int amountInPaise = orderResponse["amount"] as int;
      final String keyId = orderResponse["key_id"].toString();

      final options = {
        "key": keyId,
        "amount": amountInPaise,
        "order_id": orderId,
        "name": "Rank Crackers",
        "description": item["title"],
        "prefill": {
          "contact": "9876543210",
          "email": "demo@rankcrackers.com",
        },
        "theme": {
          "color": "#10808C",
        }
      };

      _razorpay.open(options);
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      Get.snackbar(
        "Payment Error",
        "Order create nahi hua. Backend/API check karo.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade50,
        colorText: Colors.red.shade800,
        margin: const EdgeInsets.all(12),
      );
    }
  }

  Future<Map<String, dynamic>> _createOrderOnServer({
    required String packageId,
    required int amountInRupees,
  }) async {
    final uri = Uri.parse("https://yourdomain.com/api/payment/create-order");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "package_id": packageId,
        "amount": amountInRupees,
        "currency": "INR",
        "type": "test_series",
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Create order failed");
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;

    if (data["success"] != true) {
      throw Exception("Invalid order response");
    }

    return data;
  }

  Future<void> _onPaymentSuccess(PaymentSuccessResponse response) async {
    if (payingIndex == null) return;

    try {
      final packageId = testSeries[payingIndex!]["id"].toString();

      final verifyOk = await _verifyPaymentOnServer(
        razorpayOrderId: response.orderId ?? "",
        razorpayPaymentId: response.paymentId ?? "",
        razorpaySignature: response.signature ?? "",
        packageId: packageId,
      );

      if (!mounted) return;

      if (verifyOk) {
        setState(() {
          testSeries[payingIndex!]["isPurchased"] = true;
          isLoading = false;
        });

        Get.dialog(
          Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(26),
            ),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 84,
                    width: 84,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffE9FFF2),
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: Color(0xff1AAE66),
                      size: 52,
                    ),
                  ),
                  const SizedBox(height: 16),
                  RSText(
                    "Purchase Successful",
                    style: TStyle.f18_B?.styleWith(
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ) ??
                        const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  RSText(
                    "Test series unlock ho gayi hai. Ab aap tests attempt kar sakte hain.",
                    textAlign: TextAlign.center,
                    style: TStyle.f14_B?.styleWith(
                      color: Colors.grey.shade700,
                    ) ??
                        TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                          height: 1.45,
                        ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        _openPurchasedSeries(testSeries[payingIndex!]);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: RSColor.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: RSText(
                        "View Tests",
                        style: TStyle.f14_B?.styleWith(color: Colors.white) ??
                            const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      } else {
        setState(() {
          isLoading = false;
        });

        Get.snackbar(
          "Verification Failed",
          "Payment verify nahi hua. Unlock mat karo.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade50,
          colorText: Colors.orange.shade900,
          margin: const EdgeInsets.all(12),
        );
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      Get.snackbar(
        "Verification Error",
        "Backend signature verification failed",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade50,
        colorText: Colors.red.shade800,
        margin: const EdgeInsets.all(12),
      );
    }
  }

  Future<bool> _verifyPaymentOnServer({
    required String razorpayOrderId,
    required String razorpayPaymentId,
    required String razorpaySignature,
    required String packageId,
  }) async {
    final uri = Uri.parse("https://yourdomain.com/api/payment/verify");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "type": "test_series",
        "package_id": packageId,
        "razorpay_order_id": razorpayOrderId,
        "razorpay_payment_id": razorpayPaymentId,
        "razorpay_signature": razorpaySignature,
      }),
    );

    if (response.statusCode != 200) return false;

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data["success"] == true && data["verified"] == true;
  }

  void _onPaymentError(PaymentFailureResponse response) {
    setState(() {
      isLoading = false;
    });

    Get.snackbar(
      "Payment Failed",
      response.message ?? "Transaction failed or cancelled",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade50,
      colorText: Colors.red.shade800,
      margin: const EdgeInsets.all(12),
    );
  }

  void _onExternalWallet(ExternalWalletResponse response) {
    setState(() {
      isLoading = false;
    });

    Get.snackbar(
      "Wallet Selected",
      response.walletName ?? "External wallet selected",
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
    );
  }

  void _showBuySheet(String packageId) {
    final item =
    testSeries.firstWhere((element) => element["id"].toString() == packageId);

    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Color(0xffFAFCFD),
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 5,
                  width: 56,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xff10808C), Color(0xff46A765)],
                        ),
                      ),
                      child: const Icon(
                        Icons.quiz_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: RSText(
                        "Unlock Test Series",
                        style: TStyle.f18_B?.styleWith(
                          fontWeight: FontWeight.w800,
                          color: Colors.black87,
                        ) ??
                            const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.05),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          item["banner"],
                          height: 88,
                          width: 88,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 88,
                            width: 88,
                            color: Colors.grey.shade200,
                            child: const Icon(Icons.image_not_supported),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RSText(
                              item["title"],
                              maxLine: 2,
                              style: TStyle.f14_B?.styleWith(
                                fontWeight: FontWeight.w800,
                                color: Colors.black87,
                              ) ??
                                  const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _miniTag(item["category"]),
                                _miniTag(item["subCategory"]),
                              ],
                            ),
                            const SizedBox(height: 8),
                            RSText(
                              "${item["testsCount"]} Mock Tests • ${item["validity"]}",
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
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Color(0xff10808C), Color(0xff46A765)],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText(
                        "Includes",
                        style: TStyle.f12_B?.styleWith(
                          color: Colors.white.withOpacity(.9),
                        ) ??
                            TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(.9),
                            ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const [
                          _MiniFeature(text: "Full Mock Tests"),
                          _MiniFeature(text: "Detailed Solutions"),
                          _MiniFeature(text: "Rank Analysis"),
                          _MiniFeature(text: "Performance Report"),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          RSText(
                            "₹${item["price"]}",
                            style: TStyle.f20_B?.styleWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ) ??
                                const TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                          const SizedBox(width: 10),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: RSText(
                              "₹${item["oldPrice"]}",
                              style: TStyle.f14_B?.styleWith(
                                color: Colors.white70,
                              ) ??
                                  const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isLoading ? null : () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text("Cancel"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                          Get.back();
                          _buyNow(packageId);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: RSColor.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: isLoading &&
                            payingIndex != null &&
                            testSeries[payingIndex!]["id"].toString() ==
                                packageId
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                            : RSText(
                          "Buy Test Pack",
                          style:
                          TStyle.f14_B?.styleWith(color: Colors.white) ??
                              const TextStyle(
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
      ),
      isScrollControlled: true,
    );
  }

  Widget _miniTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xffF0F7F8),
        borderRadius: BorderRadius.circular(30),
      ),
      child: RSText(
        text,
        style: TStyle.f12_B?.styleWith(
          color: RSColor.primary,
        ) ??
            TextStyle(
              fontSize: 12,
              color: RSColor.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  void _openPurchasedSeries(Map<String, dynamic> item) {
    Get.to(
          () => Scaffold(
        backgroundColor: const Color(0xffF4F8FA),
        appBar: AppBar(
          title: Text(item["title"]),
          centerTitle: true,
        ),
        body: Center(
          child: RSText(
            "Purchased Test Series: ${item["title"]}",
            style: TStyle.f16_B?.styleWith(
              fontWeight: FontWeight.w700,
            ) ??
                const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainCategorySection() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: mainCategories.length,
        itemBuilder: (context, index) {
          final item = mainCategories[index];
          final isSelected = selectedMainCategory == item;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedMainCategory = item;
                selectedSubCategory = "All";
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: isSelected
                    ? const LinearGradient(
                  colors: [Color(0xff10808C), Color(0xff46A765)],
                )
                    : null,
                color: isSelected ? null : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: isSelected
                        ? const Color(0xff10808C).withOpacity(.20)
                        : Colors.black.withOpacity(.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Center(
                child: RSText(
                  item,
                  style: TStyle.f12_B?.styleWith(
                    color: isSelected ? Colors.white : Colors.black87,
                  ) ??
                      TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSubCategorySection() {
    if (selectedMainCategory == "All" ||
        subCategoryMap[selectedMainCategory] == null) {
      return const SizedBox();
    }

    return Column(
      children: [
        const SizedBox(height: 10),
        SizedBox(
          height: 46,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: subCategoryMap[selectedMainCategory]!.length,
            itemBuilder: (context, index) {
              final subItem = subCategoryMap[selectedMainCategory]![index];
              final isSelected = selectedSubCategory == subItem;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedSubCategory = subItem;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: isSelected
                        ? const Color(0xff10808C)
                        : const Color(0xffEEF5F7),
                  ),
                  child: Center(
                    child: RSText(
                      subItem,
                      style: TStyle.f12_B?.styleWith(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xff10808C),
                      ) ??
                          TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xff10808C),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCard(Map<String, dynamic> item) {
    final bool isPurchased = item["isPurchased"] == true;
    final String packageId = item["id"].toString();
    //final  bool isWeb = MediaQuery.of(context)
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 205,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              image: DecorationImage(
                image: NetworkImage(item["banner"]),
                fit: BoxFit.cover,
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(.14),
                          Colors.black.withOpacity(.55),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 14,
                    left: 14,
                    child: Row(
                      children: [
                        _GlassChip(text: item["category"]),
                        const SizedBox(width: 8),
                        _GlassChip(text: item["subCategory"]),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 14,
                    right: 14,
                    child: _GlassChip(
                      text: isPurchased ? "Purchased" : "Locked",
                      icon: isPurchased
                          ? Icons.check_circle_rounded
                          : Icons.lock_rounded,
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText(
                          item["title"],
                          maxLine: 2,
                          style: TStyle.f18_B?.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ) ??
                              const TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                height: 1.25,
                              ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.quiz_rounded,
                                color: Colors.white, size: 17),
                            const SizedBox(width: 5),
                            Expanded(
                              child: RSText(
                                "${item["testsCount"]} tests",
                                style: TStyle.f12_B?.styleWith(
                                  color: Colors.white.withOpacity(.95),
                                ) ??
                                    TextStyle(
                                      fontSize: 12,
                                      color: Colors.white.withOpacity(.95),
                                    ),
                              ),
                            ),
                            const Icon(Icons.calendar_today_rounded,
                                color: Colors.white, size: 16),
                            const SizedBox(width: 5),
                            RSText(
                              item["validity"],
                              style: TStyle.f12_B?.styleWith(
                                color: Colors.white.withOpacity(.95),
                              ) ??
                                  TextStyle(
                                    fontSize: 12,
                                    color: Colors.white.withOpacity(.95),
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  item["description"],
                  style: TStyle.f14_B?.styleWith(
                    color: Colors.grey.shade700,
                  ) ??
                      TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                        height: 1.45,
                      ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: Color(0xffF5B400), size: 18),
                    const SizedBox(width: 4),
                    RSText(
                      "${item["rating"]} • ${item["attemptedBy"]} attempted",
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
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (!isPurchased) ...[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RSText(
                            "₹${item["price"]}",
                            style: TStyle.f20_B?.styleWith(
                              color: RSColor.primary,
                              fontWeight: FontWeight.w900,
                            ) ??
                                TextStyle(
                                  fontSize: 20,
                                  color: RSColor.primary,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                          const SizedBox(height: 2),
                          RSText(
                            "₹${item["oldPrice"]}",
                            style: TStyle.f12_B?.styleWith(
                              color: Colors.grey,
                            ) ??
                                const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                  decoration: TextDecoration.lineThrough,
                                ),
                          ),
                        ],
                      ),
                    ] else ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffE9FFF2),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              size: 18,
                              color: Color(0xff1AAE66),
                            ),
                            const SizedBox(width: 6),
                            RSText(
                              "Purchased",
                              style: TStyle.f12_B?.styleWith(
                                color: const Color(0xff1AAE66),
                              ) ??
                                  const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xff1AAE66),
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const Spacer(),
                    InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () {
                        if (isPurchased) {
                          _openPurchasedSeries(item);
                        } else {
                          _showBuySheet(packageId);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: LinearGradient(
                            colors: isPurchased
                                ? const [
                              Color(0xff1AAE66),
                              Color(0xff49C987),
                            ]
                                : const [
                              Color(0xff10808C),
                              Color(0xff46A765),
                            ],
                          ),
                        ),
                        child: RSText(
                          isPurchased ? "View Tests" : "Unlock Test Series",
                          style: TStyle.f14_B?.styleWith(color: Colors.white) ??
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F8FA).withOpacity(0.7),
      //
      body: Column(
        children: [
          const SizedBox(height: 12),
          _buildMainCategorySection(),
          _buildSubCategorySection(),
          const SizedBox(height: 10),
          Expanded(
            child: filteredList.isEmpty
                ? Center(
              child: RSText(
                "No test series found",
                style: TStyle.f14_B?.styleWith(
                  color: Colors.grey.shade700,
                ) ??
                    TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                    ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                final item = filteredList[index];
                return _buildCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassChip extends StatelessWidget {
  final String text;
  final IconData? icon;

  const _GlassChip({
    required this.text,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.14),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: Colors.white),
            const SizedBox(width: 5),
          ],
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniFeature extends StatelessWidget {
  final String text;

  const _MiniFeature({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.14),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}