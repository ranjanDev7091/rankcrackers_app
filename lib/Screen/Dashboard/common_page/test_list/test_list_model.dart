class TestListModel {
  String? parentExam;
  String? subExam;
  int? prId;
  String? prTitle;
  String? prImage;
  int? prCategory;
  int? prSubCategory;
  int? prTestType;

  //for the instruction page

  String? prQuestion;
  String? prDuration;
  String? prInstructions;

  // int? prMarks;
  // double? prNegativeMarks;

  TestListModel({
    this.prId,
    this.prTitle,
    this.prImage,
    this.prCategory,
    this.prSubCategory,
    this.prTestType,
    this.prQuestion,
    this.prDuration,
    this.prInstructions,
    // this.prMarks,
    // this.prNegativeMarks
  });

  factory TestListModel.fromJson(Map<String, dynamic> json) {
    return TestListModel(
      prId: json["PR_ID"],
      prTitle: json["PR_TITLE"],
      prImage: json["PR_IMAGE"],
      prCategory: json["PR_CATEGORY"],
      prSubCategory: json["PR_SUB_CATEGORY"],
      prTestType: json["PR_TEST_TYPE"],

      //for the instruction page
      prQuestion: json["PR_QUESTIONS"]?.toString(),
      prDuration: json["PR_DURATION"]?.toString(),
      prInstructions: json["PR_INSTRUCTION"]?.toString(),
      // prMarks: json["PR_MARKS"],
      // prNegativeMarks:
      // double.tryParse(json["PR_NEGATIVE_MARKS"].toString()),
    );
  }
}
