// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:razorpay_flutter/razorpay_flutter.dart';
//
// import '../../../../../constants/rs_c.dart';
// import '../../../../../widget/rs_t_i_b.dart';
// import '../../../../../widget/styles/rs_style.dart';
//
// class TestSeriesView extends StatefulWidget {
//   const TestSeriesView({super.key});
//
//   @override
//   State<TestSeriesView> createState() => _PremiumTestSeriesViewState();
// }
//
// class _PremiumTestSeriesViewState extends State<TestSeriesView> {
//   late Razorpay _razorpay;
//
//   bool isLoading = false;
//   int? payingIndex;
//
//   String selectedMainCategory = "All";
//   String selectedSubCategory = "All";
//
//   final List<String> mainCategories = [
//     "All",
//     "UPSC",
//     "SSC",
//     "Banking",
//     "Railway",
//     "Bihar Police",
//     "State PCS",
//   ];
//
//   final Map<String, List<String>> subCategoryMap = {
//     "UPSC": ["All", "Prelims", "Mains", "CSAT", "Optional"],
//     "SSC": ["All", "CGL", "GD", "CHSL", "MTS", "CPO", "Steno"],
//     "Banking": ["All", "SBI PO", "SBI Clerk", "IBPS PO", "IBPS Clerk", "RRB PO"],
//     "Railway": ["All", "Group D", "NTPC", "ALP", "Technician"],
//     "Bihar Police": ["All", "Constable", "SI", "Driver"],
//     "State PCS": ["All", "UP PCS", "BPSC", "MPPSC", "JPSC"],
//   };
//
//   final List<Map<String, dynamic>> testSeries = [
//     {
//       "id": "ts_001",
//       "title": "SSC CGL Full Test Series",
//       "category": "SSC",
//       "subCategory": "CGL",
//       "banner":
//       "https://images.unsplash.com/photo-1455390582262-044cdead277a?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 35,
//       "validity": "180 Days",
//       "price": 99,
//       "oldPrice": 299,
//       "rating": "4.8",
//       "attemptedBy": "18.2k",
//       "description":
//       "Full length mock tests with solutions, rank analysis and performance insights.",
//       "isPurchased": false,
//     },
//     {
//       "id": "ts_002",
//       "title": "SSC GD Practice Pack",
//       "category": "SSC",
//       "subCategory": "GD",
//       "banner":
//       "https://images.unsplash.com/photo-1509228468518-180dd4864904?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 24,
//       "validity": "150 Days",
//       "price": 79,
//       "oldPrice": 249,
//       "rating": "4.7",
//       "attemptedBy": "11.4k",
//       "description":
//       "Exam-level GD mocks with full explanations and score analysis.",
//       "isPurchased": false,
//     },
//     {
//       "id": "ts_003",
//       "title": "SSC CHSL Premium Tests",
//       "category": "SSC",
//       "subCategory": "CHSL",
//       "banner":
//       "https://images.unsplash.com/photo-1513258496099-48168024aec0?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 22,
//       "validity": "150 Days",
//       "price": 89,
//       "oldPrice": 269,
//       "rating": "4.6",
//       "attemptedBy": "9.8k",
//       "description":
//       "CHSL targeted test series with detailed solutions and analytics.",
//       "isPurchased": false,
//     },
//     {
//       "id": "ts_004",
//       "title": "UPSC Prelims Mock Pack",
//       "category": "UPSC",
//       "subCategory": "Prelims",
//       "banner":
//       "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 30,
//       "validity": "365 Days",
//       "price": 199,
//       "oldPrice": 499,
//       "rating": "4.9",
//       "attemptedBy": "21.3k",
//       "description":
//       "High-quality UPSC prelims mocks with deep performance review.",
//       "isPurchased": false,
//     },
//     {
//       "id": "ts_005",
//       "title": "IBPS PO Complete Test Series",
//       "category": "Banking",
//       "subCategory": "IBPS PO",
//       "banner":
//       "https://images.unsplash.com/photo-1521791136064-7986c2920216?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 32,
//       "validity": "365 Days",
//       "price": 149,
//       "oldPrice": 399,
//       "rating": "4.8",
//       "attemptedBy": "14.2k",
//       "description":
//       "Prelims + mains level test pack with smart analytics and reports.",
//       "isPurchased": false,
//     },
//     {
//       "id": "ts_006",
//       "title": "Railway NTPC Mega Test Pack",
//       "category": "Railway",
//       "subCategory": "NTPC",
//       "banner":
//       "https://images.unsplash.com/photo-1473448912268-2022ce9509d8?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 28,
//       "validity": "240 Days",
//       "price": 119,
//       "oldPrice": 349,
//       "rating": "4.7",
//       "attemptedBy": "10.7k",
//       "description":
//       "NTPC exam focused mocks with section reports and full analysis.",
//       "isPurchased": false,
//     },
//     {
//       "id": "ts_007",
//       "title": "Bihar Police Constable Test Series",
//       "category": "Bihar Police",
//       "subCategory": "Constable",
//       "banner":
//       "https://images.unsplash.com/photo-1588072432836-e10032774350?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 20,
//       "validity": "180 Days",
//       "price": 89,
//       "oldPrice": 259,
//       "rating": "4.6",
//       "attemptedBy": "8.6k",
//       "description":
//       "Bihar Police constable mocks with solutions and topic analysis.",
//       "isPurchased": false,
//     },
//     {
//       "id": "ts_008",
//       "title": "BPSC Prelims Test Pack",
//       "category": "State PCS",
//       "subCategory": "BPSC",
//       "banner":
//       "https://images.unsplash.com/photo-1434030216411-0b793f4b4173?q=80&w=1200&auto=format&fit=crop",
//       "testsCount": 26,
//       "validity": "300 Days",
//       "price": 159,
//       "oldPrice": 429,
//       "rating": "4.8",
//       "attemptedBy": "13.1k",
//       "description":
//       "BPSC prelims test pack with rank prediction and detailed reports.",
//       "isPurchased": false,
//     },
//   ];
//
//   List<Map<String, dynamic>> get filteredList {
//     return testSeries.where((item) {
//       final bool mainMatch = selectedMainCategory == "All"
//           ? true
//           : item["category"] == selectedMainCategory;
//
//       final bool subMatch = selectedSubCategory == "All"
//           ? true
//           : item["subCategory"] == selectedSubCategory;
//
//       return mainMatch && subMatch;
//     }).toList();
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onPaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onPaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _onExternalWallet);
//   }
//
//   @override
//   void dispose() {
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   Future<void> _buyNow(String packageId) async {
//     final int originalIndex =
//     testSeries.indexWhere((e) => e["id"].toString() == packageId);
//
//     if (originalIndex == -1) return;
//
//     final item = testSeries[originalIndex];
//
//     setState(() {
//       isLoading = true;
//       payingIndex = originalIndex;
//     });
//
//     try {
//       final orderResponse = await _createOrderOnServer(
//         packageId: item["id"].toString(),
//         amountInRupees: item["price"] as int,
//       );
//
//       final String orderId = orderResponse["order_id"].toString();
//       final int amountInPaise = orderResponse["amount"] as int;
//       final String keyId = orderResponse["key_id"].toString();
//
//       final options = {
//         "key": keyId,
//         "amount": amountInPaise,
//         "order_id": orderId,
//         "name": "Rank Crackers",
//         "description": item["title"],
//         "prefill": {
//           "contact": "9876543210",
//           "email": "demo@rankcrackers.com",
//         },
//         "theme": {
//           "color": "#10808C",
//         }
//       };
//
//       _razorpay.open(options);
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//
//       Get.snackbar(
//         "Payment Error",
//         "Order create nahi hua. Backend/API check karo.",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red.shade50,
//         colorText: Colors.red.shade800,
//         margin: const EdgeInsets.all(12),
//       );
//     }
//   }
//
//   Future<Map<String, dynamic>> _createOrderOnServer({
//     required String packageId,
//     required int amountInRupees,
//   }) async {
//     final uri = Uri.parse("https://yourdomain.com/api/payment/create-order");
//
//     final response = await http.post(
//       uri,
//       headers: {
//         "Content-Type": "application/json",
//         "Accept": "application/json",
//       },
//       body: jsonEncode({
//         "package_id": packageId,
//         "amount": amountInRupees,
//         "currency": "INR",
//         "type": "test_series",
//       }),
//     );
//
//     if (response.statusCode != 200) {
//       throw Exception("Create order failed");
//     }
//
//     final data = jsonDecode(response.body) as Map<String, dynamic>;
//
//     if (data["success"] != true) {
//       throw Exception("Invalid order response");
//     }
//
//     return data;
//   }
//
//   Future<void> _onPaymentSuccess(PaymentSuccessResponse response) async {
//     if (payingIndex == null) return;
//
//     try {
//       final packageId = testSeries[payingIndex!]["id"].toString();
//
//       final verifyOk = await _verifyPaymentOnServer(
//         razorpayOrderId: response.orderId ?? "",
//         razorpayPaymentId: response.paymentId ?? "",
//         razorpaySignature: response.signature ?? "",
//         packageId: packageId,
//       );
//
//       if (!mounted) return;
//
//       if (verifyOk) {
//         setState(() {
//           testSeries[payingIndex!]["isPurchased"] = true;
//           isLoading = false;
//         });
//
//         Get.dialog(
//           Dialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(26),
//             ),
//             child: Container(
//               padding: const EdgeInsets.all(22),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(26),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     height: 84,
//                     width: 84,
//                     decoration: const BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Color(0xffE9FFF2),
//                     ),
//                     child: const Icon(
//                       Icons.check_circle_rounded,
//                       color: Color(0xff1AAE66),
//                       size: 52,
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   RSText(
//                     "Purchase Successful",
//                     style: TStyle.f18_B?.styleWith(
//                       fontWeight: FontWeight.w800,
//                       color: Colors.black87,
//                     ) ??
//                         const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w800,
//                         ),
//                   ),
//                   const SizedBox(height: 8),
//                   RSText(
//                     "Test series unlock ho gayi hai. Ab aap tests attempt kar sakte hain.",
//                     textAlign: TextAlign.center,
//                     style: TStyle.f14_B?.styleWith(
//                       color: Colors.grey.shade700,
//                     ) ??
//                         TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey.shade700,
//                           height: 1.45,
//                         ),
//                   ),
//                   const SizedBox(height: 18),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Get.back();
//                         _openPurchasedSeries(testSeries[payingIndex!]);
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: RSColor.primary,
//                         foregroundColor: Colors.white,
//                         elevation: 0,
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                       child: RSText(
//                         "View Tests",
//                         style: TStyle.f14_B?.styleWith(color: Colors.white) ??
//                             const TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         );
//       } else {
//         setState(() {
//           isLoading = false;
//         });
//
//         Get.snackbar(
//           "Verification Failed",
//           "Payment verify nahi hua. Unlock mat karo.",
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.orange.shade50,
//           colorText: Colors.orange.shade900,
//           margin: const EdgeInsets.all(12),
//         );
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//
//       Get.snackbar(
//         "Verification Error",
//         "Backend signature verification failed",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red.shade50,
//         colorText: Colors.red.shade800,
//         margin: const EdgeInsets.all(12),
//       );
//     }
//   }
//
//   Future<bool> _verifyPaymentOnServer({
//     required String razorpayOrderId,
//     required String razorpayPaymentId,
//     required String razorpaySignature,
//     required String packageId,
//   }) async {
//     final uri = Uri.parse("https://yourdomain.com/api/payment/verify");
//
//     final response = await http.post(
//       uri,
//       headers: {
//         "Content-Type": "application/json",
//         "Accept": "application/json",
//       },
//       body: jsonEncode({
//         "type": "test_series",
//         "package_id": packageId,
//         "razorpay_order_id": razorpayOrderId,
//         "razorpay_payment_id": razorpayPaymentId,
//         "razorpay_signature": razorpaySignature,
//       }),
//     );
//
//     if (response.statusCode != 200) return false;
//
//     final data = jsonDecode(response.body) as Map<String, dynamic>;
//     return data["success"] == true && data["verified"] == true;
//   }
//
//   void _onPaymentError(PaymentFailureResponse response) {
//     setState(() {
//       isLoading = false;
//     });
//
//     Get.snackbar(
//       "Payment Failed",
//       response.message ?? "Transaction failed or cancelled",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.red.shade50,
//       colorText: Colors.red.shade800,
//       margin: const EdgeInsets.all(12),
//     );
//   }
//
//   void _onExternalWallet(ExternalWalletResponse response) {
//     setState(() {
//       isLoading = false;
//     });
//
//     Get.snackbar(
//       "Wallet Selected",
//       response.walletName ?? "External wallet selected",
//       snackPosition: SnackPosition.BOTTOM,
//       margin: const EdgeInsets.all(12),
//     );
//   }
//
//   void _showBuySheet(String packageId) {
//     final item =
//     testSeries.firstWhere((element) => element["id"].toString() == packageId);
//
//     Get.bottomSheet(
//       Container(
//         decoration: const BoxDecoration(
//           color: Color(0xffFAFCFD),
//           borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//         ),
//         child: SafeArea(
//           top: false,
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   height: 5,
//                   width: 56,
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     borderRadius: BorderRadius.circular(50),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Container(
//                       height: 48,
//                       width: 48,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(16),
//                         gradient: const LinearGradient(
//                           colors: [Color(0xff10808C), Color(0xff46A765)],
//                         ),
//                       ),
//                       child: const Icon(
//                         Icons.quiz_rounded,
//                         color: Colors.white,
//                         size: 24,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: RSText(
//                         "Unlock Test Series",
//                         style: TStyle.f18_B?.styleWith(
//                           fontWeight: FontWeight.w800,
//                           color: Colors.black87,
//                         ) ??
//                             const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w800,
//                             ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 18),
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(14),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(22),
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(.05),
//                         blurRadius: 18,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(16),
//                         child: Image.network(
//                           item["banner"],
//                           height: 88,
//                           width: 88,
//                           fit: BoxFit.cover,
//                           errorBuilder: (_, __, ___) => Container(
//                             height: 88,
//                             width: 88,
//                             color: Colors.grey.shade200,
//                             child: const Icon(Icons.image_not_supported),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             RSText(
//                               item["title"],
//                               maxLine: 2,
//                               style: TStyle.f14_B?.styleWith(
//                                 fontWeight: FontWeight.w800,
//                                 color: Colors.black87,
//                               ) ??
//                                   const TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w800,
//                                   ),
//                             ),
//                             const SizedBox(height: 8),
//                             Wrap(
//                               spacing: 8,
//                               runSpacing: 8,
//                               children: [
//                                 _miniTag(item["category"]),
//                                 _miniTag(item["subCategory"]),
//                               ],
//                             ),
//                             const SizedBox(height: 8),
//                             RSText(
//                               "${item["testsCount"]} Mock Tests • ${item["validity"]}",
//                               style: TStyle.f12_B?.styleWith(
//                                 color: Colors.grey.shade700,
//                               ) ??
//                                   TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey.shade700,
//                                   ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(18),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(24),
//                     gradient: const LinearGradient(
//                       colors: [Color(0xff10808C), Color(0xff46A765)],
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       RSText(
//                         "Includes",
//                         style: TStyle.f12_B?.styleWith(
//                           color: Colors.white.withOpacity(.9),
//                         ) ??
//                             TextStyle(
//                               fontSize: 12,
//                               color: Colors.white.withOpacity(.9),
//                             ),
//                       ),
//                       const SizedBox(height: 10),
//                       Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         children: const [
//                           _MiniFeature(text: "Full Mock Tests"),
//                           _MiniFeature(text: "Detailed Solutions"),
//                           _MiniFeature(text: "Rank Analysis"),
//                           _MiniFeature(text: "Performance Report"),
//                         ],
//                       ),
//                       const SizedBox(height: 14),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           RSText(
//                             "₹${item["price"]}",
//                             style: TStyle.f20_B?.styleWith(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w900,
//                             ) ??
//                                 const TextStyle(
//                                   fontSize: 24,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w900,
//                                 ),
//                           ),
//                           const SizedBox(width: 10),
//                           Padding(
//                             padding: const EdgeInsets.only(bottom: 4),
//                             child: RSText(
//                               "₹${item["oldPrice"]}",
//                               style: TStyle.f14_B?.styleWith(
//                                 color: Colors.white70,
//                               ) ??
//                                   const TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.white70,
//                                     decoration: TextDecoration.lineThrough,
//                                   ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 18),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: isLoading ? null : () => Get.back(),
//                         style: OutlinedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                         ),
//                         child: const Text("Cancel"),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       flex: 2,
//                       child: ElevatedButton(
//                         onPressed: isLoading
//                             ? null
//                             : () {
//                           Get.back();
//                           _buyNow(packageId);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: RSColor.primary,
//                           foregroundColor: Colors.white,
//                           elevation: 0,
//                           padding: const EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                         ),
//                         child: isLoading &&
//                             payingIndex != null &&
//                             testSeries[payingIndex!]["id"].toString() ==
//                                 packageId
//                             ? const SizedBox(
//                           height: 20,
//                           width: 20,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2.5,
//                             color: Colors.white,
//                           ),
//                         )
//                             : RSText(
//                           "Buy Test Pack",
//                           style:
//                           TStyle.f14_B?.styleWith(color: Colors.white) ??
//                               const TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       isScrollControlled: true,
//     );
//   }
//
//   Widget _miniTag(String text) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xffF0F7F8),
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: RSText(
//         text,
//         style: TStyle.f12_B?.styleWith(
//           color: RSColor.primary,
//         ) ??
//             TextStyle(
//               fontSize: 12,
//               color: RSColor.primary,
//               fontWeight: FontWeight.bold,
//             ),
//       ),
//     );
//   }
//
//   void _openPurchasedSeries(Map<String, dynamic> item) {
//     Get.to(
//           () => Scaffold(
//         backgroundColor: const Color(0xffF4F8FA),
//         appBar: AppBar(
//           title: Text(item["title"]),
//           centerTitle: true,
//         ),
//         body: Center(
//           child: RSText(
//             "Purchased Test Series: ${item["title"]}",
//             style: TStyle.f16_B?.styleWith(
//               fontWeight: FontWeight.w700,
//             ) ??
//                 const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                 ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMainCategorySection() {
//     return SizedBox(
//       height: 40,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         itemCount: mainCategories.length,
//         itemBuilder: (context, index) {
//           final item = mainCategories[index];
//           final isSelected = selectedMainCategory == item;
//
//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 selectedMainCategory = item;
//                 selectedSubCategory = "All";
//               });
//             },
//             child: Container(
//               margin: const EdgeInsets.only(right: 10),
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 gradient: isSelected
//                     ? const LinearGradient(
//                   colors: [Color(0xff10808C), Color(0xff46A765)],
//                 )
//                     : null,
//                 color: isSelected ? null : Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: isSelected
//                         ? const Color(0xff10808C).withOpacity(.20)
//                         : Colors.black.withOpacity(.04),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   )
//                 ],
//               ),
//               child: Center(
//                 child: RSText(
//                   item,
//                   style: TStyle.f12_B?.styleWith(
//                     color: isSelected ? Colors.white : Colors.black87,
//                   ) ??
//                       TextStyle(
//                         color: isSelected ? Colors.white : Colors.black87,
//                         fontWeight: FontWeight.bold,
//                       ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildSubCategorySection() {
//     if (selectedMainCategory == "All" ||
//         subCategoryMap[selectedMainCategory] == null) {
//       return const SizedBox();
//     }
//
//     return Column(
//       children: [
//         const SizedBox(height: 10),
//         SizedBox(
//           height: 46,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             itemCount: subCategoryMap[selectedMainCategory]!.length,
//             itemBuilder: (context, index) {
//               final subItem = subCategoryMap[selectedMainCategory]![index];
//               final isSelected = selectedSubCategory == subItem;
//
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     selectedSubCategory = subItem;
//                   });
//                 },
//                 child: Container(
//                   margin: const EdgeInsets.only(right: 8),
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(24),
//                     color: isSelected
//                         ? const Color(0xff10808C)
//                         : const Color(0xffEEF5F7),
//                   ),
//                   child: Center(
//                     child: RSText(
//                       subItem,
//                       style: TStyle.f12_B?.styleWith(
//                         color: isSelected
//                             ? Colors.white
//                             : const Color(0xff10808C),
//                       ) ??
//                           TextStyle(
//                             color: isSelected
//                                 ? Colors.white
//                                 : const Color(0xff10808C),
//                             fontWeight: FontWeight.w600,
//                           ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildCard(Map<String, dynamic> item) {
//     final bool isPurchased = item["isPurchased"] == true;
//     final String packageId = item["id"].toString();
//     //final  bool isWeb = MediaQuery.of(context)
//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(28),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.05),
//             blurRadius: 24,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             height: 205,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
//               image: DecorationImage(
//                 image: NetworkImage(item["banner"]),
//                 fit: BoxFit.cover,
//               ),
//             ),
//             child: ClipRRect(
//               borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
//               child: Stack(
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           Colors.black.withOpacity(.14),
//                           Colors.black.withOpacity(.55),
//                         ],
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 14,
//                     left: 14,
//                     child: Row(
//                       children: [
//                         _GlassChip(text: item["category"]),
//                         const SizedBox(width: 8),
//                         _GlassChip(text: item["subCategory"]),
//                       ],
//                     ),
//                   ),
//                   Positioned(
//                     top: 14,
//                     right: 14,
//                     child: _GlassChip(
//                       text: isPurchased ? "Purchased" : "Locked",
//                       icon: isPurchased
//                           ? Icons.check_circle_rounded
//                           : Icons.lock_rounded,
//                     ),
//                   ),
//                   Positioned(
//                     left: 16,
//                     right: 16,
//                     bottom: 16,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         RSText(
//                           item["title"],
//                           maxLine: 2,
//                           style: TStyle.f18_B?.styleWith(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w800,
//                           ) ??
//                               const TextStyle(
//                                 fontSize: 18,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.w800,
//                                 height: 1.25,
//                               ),
//                         ),
//                         const SizedBox(height: 10),
//                         Row(
//                           children: [
//                             const Icon(Icons.quiz_rounded,
//                                 color: Colors.white, size: 17),
//                             const SizedBox(width: 5),
//                             Expanded(
//                               child: RSText(
//                                 "${item["testsCount"]} tests",
//                                 style: TStyle.f12_B?.styleWith(
//                                   color: Colors.white.withOpacity(.95),
//                                 ) ??
//                                     TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.white.withOpacity(.95),
//                                     ),
//                               ),
//                             ),
//                             const Icon(Icons.calendar_today_rounded,
//                                 color: Colors.white, size: 16),
//                             const SizedBox(width: 5),
//                             RSText(
//                               item["validity"],
//                               style: TStyle.f12_B?.styleWith(
//                                 color: Colors.white.withOpacity(.95),
//                               ) ??
//                                   TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.white.withOpacity(.95),
//                                   ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 RSText(
//                   item["description"],
//                   style: TStyle.f14_B?.styleWith(
//                     color: Colors.grey.shade700,
//                   ) ??
//                       TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey.shade700,
//                         height: 1.45,
//                       ),
//                 ),
//                 const SizedBox(height: 14),
//                 Row(
//                   children: [
//                     const Icon(Icons.star_rounded,
//                         color: Color(0xffF5B400), size: 18),
//                     const SizedBox(width: 4),
//                     RSText(
//                       "${item["rating"]} • ${item["attemptedBy"]} attempted",
//                       style: TStyle.f12_B?.styleWith(
//                         color: Colors.grey.shade700,
//                       ) ??
//                           TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey.shade700,
//                           ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     if (!isPurchased) ...[
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           RSText(
//                             "₹${item["price"]}",
//                             style: TStyle.f20_B?.styleWith(
//                               color: RSColor.primary,
//                               fontWeight: FontWeight.w900,
//                             ) ??
//                                 TextStyle(
//                                   fontSize: 20,
//                                   color: RSColor.primary,
//                                   fontWeight: FontWeight.w900,
//                                 ),
//                           ),
//                           const SizedBox(height: 2),
//                           RSText(
//                             "₹${item["oldPrice"]}",
//                             style: TStyle.f12_B?.styleWith(
//                               color: Colors.grey,
//                             ) ??
//                                 const TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey,
//                                   decoration: TextDecoration.lineThrough,
//                                 ),
//                           ),
//                         ],
//                       ),
//                     ] else ...[
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 8,
//                         ),
//                         decoration: BoxDecoration(
//                           color: const Color(0xffE9FFF2),
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               Icons.check_circle_rounded,
//                               size: 18,
//                               color: Color(0xff1AAE66),
//                             ),
//                             const SizedBox(width: 6),
//                             RSText(
//                               "Purchased",
//                               style: TStyle.f12_B?.styleWith(
//                                 color: const Color(0xff1AAE66),
//                               ) ??
//                                   const TextStyle(
//                                     fontSize: 12,
//                                     color: Color(0xff1AAE66),
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                     const Spacer(),
//                     InkWell(
//                       borderRadius: BorderRadius.circular(18),
//                       onTap: () {
//                         if (isPurchased) {
//                           _openPurchasedSeries(item);
//                         } else {
//                           _showBuySheet(packageId);
//                         }
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 18,
//                           vertical: 14,
//                         ),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(18),
//                           gradient: LinearGradient(
//                             colors: isPurchased
//                                 ? const [
//                               Color(0xff1AAE66),
//                               Color(0xff49C987),
//                             ]
//                                 : const [
//                               Color(0xff10808C),
//                               Color(0xff46A765),
//                             ],
//                           ),
//                         ),
//                         child: RSText(
//                           isPurchased ? "View Tests" : "Unlock Test Series",
//                           style: TStyle.f14_B?.styleWith(color: Colors.white) ??
//                               const TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF4F8FA).withOpacity(0.7),
//       //
//       body: Column(
//         children: [
//           const SizedBox(height: 12),
//           _buildMainCategorySection(),
//           _buildSubCategorySection(),
//           const SizedBox(height: 10),
//           Expanded(
//             child: filteredList.isEmpty
//                 ? Center(
//               child: RSText(
//                 "No test series found",
//                 style: TStyle.f14_B?.styleWith(
//                   color: Colors.grey.shade700,
//                 ) ??
//                     TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey.shade700,
//                     ),
//               ),
//             )
//                 : ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               itemCount: filteredList.length,
//               itemBuilder: (context, index) {
//                 final item = filteredList[index];
//                 return _buildCard(item);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _GlassChip extends StatelessWidget {
//   final String text;
//   final IconData? icon;
//
//   const _GlassChip({
//     required this.text,
//     this.icon,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(.14),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: Colors.white.withOpacity(.14)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           if (icon != null) ...[
//             Icon(icon, size: 15, color: Colors.white),
//             const SizedBox(width: 5),
//           ],
//           Text(
//             text,
//             style: const TextStyle(
//               fontSize: 12,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _MiniFeature extends StatelessWidget {
//   final String text;
//
//   const _MiniFeature({required this.text});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(.14),
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: Text(
//         text,
//         style: const TextStyle(
//           fontSize: 12,
//           color: Colors.white,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//     );
//   }
// }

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
        "Order create Not Available. Please Check Backend/API  .",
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
                    "Test series unlock.Now attempt Your Exams",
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
          "Payment not verified ",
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
          color: Color(0xffF8FAFC), // Light off-white background as per image
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // --- Drag Handle ---
                  Center(
                    child: Container(
                      height: 5,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      "assets/Images/unlock_image.png",
                      width: double.infinity,
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // --- Test Series Info Card ---
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item["banner"],
                            height: 64,
                            width: 64,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 64,
                              width: 64,
                              color: Colors.grey.shade200,
                              child: const Icon(Icons.image_not_supported),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RSText(
                                item["title"],
                                maxLine: 1,
                                style: TStyle.f14_B?.styleWith(
                                  fontWeight: FontWeight.w800,
                                  color: Colors.black87,
                                ) ?? const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.black87),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  _purpleTag(item["category"]),
                                  const SizedBox(width: 6),
                                  _purpleTag(item["subCategory"]),
                                ],
                              ),
                              const SizedBox(height: 8),
                              RSText(
                                "${item["testsCount"]} Mock Tests • ${item["validity"]}",
                                style: TStyle.f12_M?.styleWith(
                                  color: Colors.grey.shade600,
                                ) ?? TextStyle(fontSize: 12, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // --- Includes Section Grid ---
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
                        RSText(
                          "Includes",
                          style: TStyle.f14_B?.styleWith(
                            color: RSColor.cbtTeal,
                            fontWeight: FontWeight.w800,
                          ) ?? TextStyle(fontSize: 14, color: RSColor.cbtTeal, fontWeight: FontWeight.w800),
                        ),
                        Container(
                          height: 2,
                          width: 24,
                          margin: const EdgeInsets.only(top: 4, bottom: 16),
                          decoration: BoxDecoration(
                            color: RSColor.cbtTeal,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        // Row 1
                        Row(
                          children: [
                            Expanded(child: _featureItem(icon: Icons.description_outlined, iconColor: const Color(0xFF0284C7), bgColor: const Color(0xFFE0F2FE), title: "Full Mock Tests", desc: "Topic-wise & section-wise mock tests")),
                            const SizedBox(width: 12),
                            Expanded(child: _featureItem(icon: Icons.menu_book_rounded, iconColor: const Color(0xFF9333EA), bgColor: const Color(0xFFF3E8FF), title: "Detailed Solutions", desc: "Step-by-step solutions for every question")),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Row 2
                        Row(
                          children: [
                            Expanded(child: _featureItem(icon: Icons.insert_chart_outlined, iconColor: const Color(0xFFDB2777), bgColor: const Color(0xFFFCE7F3), title: "Rank Analysis", desc: "Compare your rank with other aspirants")),
                            const SizedBox(width: 12),
                            Expanded(child: _featureItem(icon: Icons.analytics_outlined, iconColor: const Color(0xFF16A34A), bgColor: const Color(0xFFDCFCE7), title: "Performance Report", desc: "In-depth performance & progress report")),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // --- Special Offer Price Banner ---
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF135049), // Image jaisa dark teal background
                      borderRadius: BorderRadius.circular(30), // Pill shape
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Left Icon with thin border
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
                          ),
                          child: const Icon(Icons.local_offer_outlined, color: Color(0xFF4ADE80), size: 18), // Vibrant green
                        ),
                        const SizedBox(width: 12),

                        // Texts
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RSText(
                                "Special Offer",
                                style: TStyle.f14_B?.styleWith(color: const Color(0xFF4ADE80), fontWeight: FontWeight.w700)
                                    ?? const TextStyle(fontSize: 14, color: Color(0xFF4ADE80), fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 2),
                              RSText(
                                "Limited time offer for serious\naspirants!",
                                maxLine: 2,
                                style: TStyle.f10_M?.styleWith(color: Colors.white70)
                                    ?? const TextStyle(fontSize: 10, color: Colors.white70, height: 1.2),
                              ),
                            ],
                          ),
                        ),

                        // Price section (Center aligned horizontally next to each other)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            RSText(
                              "₹${item["price"]}",
                              style: TStyle.f24_R?.styleWith(color: Colors.white, fontWeight: FontWeight.w800)
                                  ?? const TextStyle(fontSize: 26, color: Colors.white, fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "₹${item["oldPrice"]}",
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white60,
                                decoration: TextDecoration.lineThrough,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // --- Action Buttons ---
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isLoading ? null : () => Get.back(),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.grey.shade300, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w700, fontSize: 14),
                          ),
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
                            backgroundColor: RSColor.cbtNewPrimary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: isLoading &&
                              payingIndex != null &&
                              testSeries[payingIndex!]["id"].toString() ==
                                  packageId
                              ?  SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: RSColor.cbtNewPrimary
                            ),
                          )
                              : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.lock_open_rounded, size: 18, color: Colors.white),
                              const SizedBox(width: 8),
                              RSText(
                                "Buy Test Pack",
                                style: TStyle.f14_B?.styleWith(color: Colors.white, fontWeight: FontWeight.w700) ??
                                    const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ],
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
      ),
      isScrollControlled: true,
    );
  }

  // --- HELPER WIDGETS FOR BOTTOM SHEET ---
  Widget _purpleTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF), // Light purple bg
        borderRadius: BorderRadius.circular(20),
      ),
      child: RSText(
        text,
        style: TStyle.f10_B?.styleWith(
          color: const Color(0xFF9333EA), // Purple text
          fontWeight: FontWeight.w700,
        ) ?? const TextStyle(fontSize: 10, color: Color(0xFF9333EA), fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _featureItem({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required String desc,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 16),
          ),
          const SizedBox(height: 10),
          RSText(
            title,
            maxLine: 1,
            style: TStyle.f12_B?.styleWith(
                fontWeight: FontWeight.w800,
                color: Colors.black87
            ) ?? const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.black87),
          ),
          const SizedBox(height: 4),
          RSText(
            desc,
            maxLine: 2,
            style: TStyle.f10_M?.styleWith(
                color: Colors.grey.shade500
            ) ?? TextStyle(fontSize: 10, color: Colors.grey.shade500, height: 1.3),
          ),
        ],
      ),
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
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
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
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? RSColor.cbtNewPrimary.withOpacity(0.8) : Colors.grey.shade100, // Image ke according solid colors
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: RSText(
                  item,
                  style: TStyle.f14_M?.styleWith(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ) ?? TextStyle(
                    color: isSelected ? RSColor.cbtNewPrimarySoft.withOpacity(0.2) : Colors.black87,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- NAYA SUB CATEGORY SECTION (Clean Design) ---
  Widget _buildSubCategorySection() {
    if (selectedMainCategory == "All" ||
        subCategoryMap[selectedMainCategory] == null) {
      return const SizedBox();
    }

    return Column(
      children: [
        const SizedBox(height: 12),
        SizedBox(
          height: 38,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? RSColor.cbtTeal : Colors.grey.shade300,
                      width: 1,
                    ),
                    color: isSelected ? RSColor.cbtTeal.withOpacity(0.1) : Colors.transparent,
                  ),
                  child: Center(
                    child: RSText(
                      subItem,
                      style: TStyle.f12_B?.styleWith(
                        color: isSelected ? RSColor.cbtTeal : Colors.grey.shade700,
                      ) ?? TextStyle(
                        color: isSelected ? RSColor.cbtTeal : Colors.grey.shade700,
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

  // --- NAYA CARD DESIGN (Exact Image Match) ---
  Widget _buildCard(Map<String, dynamic> item) {
    final bool isPurchased = item["isPurchased"] == true;
    final String packageId = item["id"].toString();

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---- IMAGE & OVERLAYS ----
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              image: DecorationImage(
                image: NetworkImage(item["banner"]),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // Bottom Gradient overlay for Text readability
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(0), bottom: Radius.circular(0)),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.85)],
                      ),
                    ),
                  ),
                ),
                // Top Left Tags (SSC, CGL)
                Positioned(
                  top: 12, left: 12,
                  child: Row(
                    children: [
                      _darkTag(item["category"]),
                      const SizedBox(width: 8),
                      _darkTag(item["subCategory"]),
                    ],
                  ),
                ),
                // Top Right Lock Tag
                Positioned(
                  top: 12, right: 12,
                  child: _darkTag(
                    isPurchased ? "Purchased" : "Locked",
                    icon: isPurchased ? Icons.check_circle_rounded : Icons.lock_rounded,
                  ),
                ),
                // Title Text at Bottom
                Positioned(
                  left: 16, right: 16, bottom: 12,
                  child: RSText(
                    item["title"],
                    maxLine: 2,
                    style: TStyle.f18_B?.styleWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ) ?? const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ---- CARD BODY (Text & Pricing) ----
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column: Description, Rating, Tests Info
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText(
                        item["description"],
                        maxLine: 2,
                        style: TStyle.f12_M?.styleWith(
                          color: Colors.grey.shade600,
                        ) ?? TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Rating Row
                      Row(
                        children: [
                          const Icon(Icons.star, color: Color(0xFFFF6D00), size: 16),
                          const SizedBox(width: 4),
                          RSText(
                            "${item["rating"]} ",
                            style: TStyle.f12_B?.styleWith(
                              color: const Color(0xFFFF6D00),
                              fontWeight: FontWeight.w700,
                            ) ?? const TextStyle(fontSize: 12, color: Color(0xFFFF6D00), fontWeight: FontWeight.bold),
                          ),
                          RSText(
                            "(${item["attemptedBy"]} Attempts)",
                            style: TStyle.f12_M?.styleWith(
                              color: Colors.grey.shade400,
                            ) ?? TextStyle(fontSize: 12, color: Colors.grey.shade400),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Tests & Validity Row
                      Row(
                        children: [
                          Icon(Icons.description_outlined, size: 14, color: Colors.grey.shade500),
                          const SizedBox(width: 4),
                          RSText(
                            "${item["testsCount"]} Tests",
                            style: TStyle.f12_M?.styleWith(color: Colors.grey.shade600) ?? TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                          const SizedBox(width: 14),
                          Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey.shade500),
                          const SizedBox(width: 4),
                          RSText(
                            item["validity"],
                            style: TStyle.f12_M?.styleWith(color: Colors.grey.shade600) ?? TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // Right Column: Prices & Button
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Current Price
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          RSText(
                            "₹",
                            style: TStyle.f16_B?.styleWith(fontWeight: FontWeight.w900, color: Colors.black87) ?? const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.black87),
                          ),
                          RSText(
                            "${item["price"]}",
                            style: TStyle.f24_R?.styleWith(fontWeight: FontWeight.w900, color: Colors.black87) ?? const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.black87),
                          ),
                        ],
                      ),
                      // Old Price (Safe Text widget using standard style for strikethrough)
                      Text(
                        "₹${item["oldPrice"]}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade400,
                          decoration: TextDecoration.lineThrough,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 14),


                      InkWell(
                        onTap: () {
                          if (isPurchased) {
                            _openPurchasedSeries(item);
                          } else {
                            _showBuySheet(packageId);
                          }
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: isPurchased ? RSColor.cbtNewPrimary : RSColor.cbtNewPrimary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(isPurchased ? Icons.remove_red_eye : Icons.lock_rounded, color: Colors.white, size: 14),
                              const SizedBox(width: 6),
                              RSText(
                                isPurchased ? "View" : "Unlock",
                                style: TStyle.f12_B?.styleWith(color: Colors.white, fontWeight: FontWeight.w600) ?? const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Changed background to white
      body: Column(
        children: [
          const SizedBox(height: 16),
          _buildMainCategorySection(),
          _buildSubCategorySection(),
          const SizedBox(height: 16),
          Expanded(
            child: filteredList.isEmpty
                ? Center(
              child: RSText(
                "No test series found",
                style: TStyle.f14_B?.styleWith(
                  color: Colors.grey.shade700,
                ) ?? TextStyle(fontSize: 14, color: Colors.grey.shade700),
              ),
            )
                : ListView.builder(
              physics: const BouncingScrollPhysics(),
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


class _darkTag extends StatelessWidget {
  final String text;
  final IconData? icon;

  const _darkTag(this.text, {this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF333A42).withOpacity(0.85), // Solid dark grey
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: Colors.white),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white,
              fontWeight: FontWeight.w600,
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