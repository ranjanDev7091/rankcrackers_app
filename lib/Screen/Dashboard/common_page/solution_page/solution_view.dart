import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:rank_crackers/constants/rs_c.dart';

import 'solution_controller.dart';

class SolutionView extends GetView<SolutionController> {
  const SolutionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor:RSColor.cbtNewPrimary.withOpacity(0.4),
        centerTitle: true,
        title: const Text(
          "Solution",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
          ),
          onPressed: () {
            _showExitBottomSheet(context);
          },
        ),
        actions: [

          Obx(() {
            return IconButton(
              onPressed: controller.toggleBookmark,
              icon: Icon(
                controller.isBookmarked()
                    ? Icons.bookmark
                    : Icons.bookmark_border,
                color: Colors.black,
              ),
            );
          }),

          IconButton(
            onPressed: controller.reportQuestion,
            icon: const Icon(
              Icons.flag_outlined,
              color: Colors.black,
            ),
          ),

        ],
      ),

      body: Obx(() {
        final q = controller.question;

        return GestureDetector(
            onHorizontalDragEnd: (details) {

              if (details.primaryVelocity! < 0) {
                controller.nextQuestion();
              }

              if (details.primaryVelocity! > 0) {
                controller.previousQuestion();
              }
            },
            child:  Column(

              children: [

                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: const Color(0xff10808C),
                        child: Text(
                          "${controller.currentQuestion.value + 1}",
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),

                      const SizedBox(width: 12),
                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Text(
                              "Question ${controller.currentQuestion.value +
                                  1} of ${controller.totalQuestions}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            LinearProgressIndicator(
                              value:
                              (controller.currentQuestion.value + 1) /
                                  controller.totalQuestions,
                            )

                          ],

                        ),

                      )

                    ],

                  ),

                ),

                Container(
                  margin: const EdgeInsets.all(15),

                  child: Row(

                    children: [

                      _summaryBox(
                        "Correct",
                        controller.correctCount.toString(),
                        Colors.green,
                      ),

                      const SizedBox(width:8),

                      _summaryBox(
                        "Wrong",
                        controller.wrongCount.toString(),
                        Colors.red,
                      ),

                      const SizedBox(width:8),

                      _summaryBox(
                        "Skipped",
                        controller.skippedCount.toString(),
                        Colors.orange,
                      ),

                    ],

                  ),
                ),

                Expanded(

                  child: SingleChildScrollView(

                    padding:
                    const EdgeInsets.all(15),

                    child: Column(

                      children: [

                        /// Question Card

                        Card(

                          elevation: 2,

                          shape:
                          RoundedRectangleBorder(

                            borderRadius:
                            BorderRadius.circular(15),

                          ),

                          child: Padding(

                            padding:
                            const EdgeInsets.all(16),

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Row(

                                  children: [

                                    Container(

                                      padding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6),

                                      decoration: BoxDecoration(

                                          color:
                                          Colors.teal,

                                          borderRadius:
                                          BorderRadius.circular(30)

                                      ),

                                      child: Text(

                                        "${q.marks} Marks",

                                        style:
                                        const TextStyle(

                                            color: Colors.white),

                                      ),

                                    ),

                                    const Spacer(),

                                    Text(

                                      "-${q.negativeMarks}",

                                      style:
                                      const TextStyle(

                                          color: Colors.red,

                                          fontWeight:
                                          FontWeight.bold),

                                    )

                                  ],

                                ),

                                const SizedBox(height: 20),

                                HtmlWidget(
                                  q.question ?? "",
                                ),

                                if((q.image ?? "").isNotEmpty)

                                  Padding(

                                    padding:
                                    const EdgeInsets.only(top: 15),

                                    child: ClipRRect(

                                      borderRadius:
                                      BorderRadius.circular(12),

                                      child: GestureDetector(

                                        onTap: (){

                                          Get.dialog(

                                            Dialog(

                                              child: InteractiveViewer(

                                                minScale:1,

                                                maxScale:5,

                                                child: Image.network(
                                                  q.image!,
                                                  fit: BoxFit.contain,
                                                ),

                                              ),

                                            ),

                                          );

                                        },

                                        child: Hero(

                                          tag:q.image!,

                                          child: Image.network(
                                            q.image!,
                                          ),

                                        ),

                                      ),

                                    ),

                                  ),

                              ],

                            ),

                          ),

                        ),

                        const SizedBox(height: 15),

                        _optionTile(
                            "1",
                            q.option1 ?? ""),

                        _optionTile(
                            "2",
                            q.option2 ?? ""),

                        _optionTile(
                            "3",
                            q.option3 ?? ""),

                        _optionTile(
                            "4",
                            q.option4 ?? ""),

                        const SizedBox(height: 20),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.green),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Correct Answer : ${controller.getCorrectAnswer()}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                const Row(
                                  children: [
                                    Icon(Icons.lightbulb,color: Colors.orange),
                                    SizedBox(width: 8),
                                    Text(
                                      "Explanation",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 15),

                                HtmlWidget(
                                  q.solution ?? "No Solution Available",
                                ),

                              ],
                            ),
                          ),
                        ),

                      ],

                    ),

                  ),

                ),

                Container(
                  padding: const EdgeInsets.all(15),
                  color: Colors.white,
                  child: Row(
                    children: [

                      Expanded(
                        child: ElevatedButton(
                          onPressed: controller.isFirst
                              ? null
                              : controller.previousQuestion,
                          child: const Text("Previous"),
                        ),
                      ),

                      const SizedBox(width: 12),

                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) {
                              return Container(
                                padding: const EdgeInsets.all(18),
                                height: Get.height * .55,
                                child: Column(
                                  children: [

                                    const Text(
                                      "Question Palette",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 20),

                                    Expanded(
                                      child: GridView.builder(
                                        itemCount: controller.totalQuestions,
                                        gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 5,
                                          crossAxisSpacing: 10,
                                          mainAxisSpacing: 10,
                                        ),
                                        itemBuilder: (_, index) {
                                          return InkWell(
                                            onTap: () {
                                              controller.jumpToQuestion(index);
                                              Get.back();
                                            },
                                            child: Obx(() {
                                              return Container(
                                                decoration: BoxDecoration(
                                                  color: controller.paletteColor(index),
                                                  borderRadius:
                                                  BorderRadius.circular(12),
                                                ),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  "${index + 1}",
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              );
                                            }),
                                          );
                                        },
                                      ),
                                    ),

                                  ],
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: RSColor.cbtNewPrimary.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.grid_view_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: controller.isLast
                              ? null
                              : controller.nextQuestion,
                          child: const Text("Next"),
                        ),
                      ),

                    ],
                  ),
                ),

              ],
            )
            );

      }),

    );
  }

  Widget _optionTile(String option,
      String title,) {
    Color bg = Colors.white;

    Color border = Colors.grey.shade300;

    IconData? icon;

    if (controller.isCorrect(int.parse(option))) {
      bg = Colors.green.shade50;

      border = Colors.green;

      icon = Icons.check_circle;
    }

    else if (controller.isWrong(int.parse(option))) {
      bg = Colors.red.shade50;

      border = Colors.red;

      icon = Icons.cancel;
    }

    return Container(

      margin:
      const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(

        color: bg,

        borderRadius:
        BorderRadius.circular(14),

        border:
        Border.all(color: border, width: 2),

      ),

      child: ListTile(

        leading: CircleAvatar(

          backgroundColor: border,

          child: Text(

            option,

            style: const TextStyle(
                color: Colors.white),

          ),

        ),

        title: HtmlWidget(title),

        trailing: icon == null
            ? null
            : Icon(icon, color: border),

      ),

    );
  }

  Widget _summaryBox(
      String title,
      String value,
      Color color,
      ){

    return Expanded(

      child: Container(

        height: 70,

        decoration: BoxDecoration(

          color: color.withOpacity(.08),

          borderRadius:
          BorderRadius.circular(15),

        ),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Text(

              value,

              style: TextStyle(

                fontSize:22,

                fontWeight: FontWeight.bold,

                color: color,

              ),

            ),

            Text(title),

          ],

        ),

      ),

    );

  }

}

void _showExitBottomSheet(BuildContext context) {

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) {

      return Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),

        child: SafeArea(

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              Container(
                width: 55,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),

              const SizedBox(height: 22),

              const CircleAvatar(
                radius: 32,
                backgroundColor: Color(0xffFFF4E5),
                child: Icon(
                  Icons.exit_to_app_rounded,
                  color: Colors.orange,
                  size: 34,
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                "Exit Solution?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "You will return to the Result page.\nYou can open the solution again anytime.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 25),

              Row(

                children: [

                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text("Stay"),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: RSColor.error.withOpacity(0.6),
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        Get.back(); // BottomSheet

                        Future.delayed(const Duration(milliseconds: 100), () {
                          Get.back();
                        });
                      },
                      child: const Text(
                        "Exit",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),

                ],
              ),

            ],
          ),
        ),
      );
    },
  );
}