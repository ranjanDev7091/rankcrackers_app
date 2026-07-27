class QuestionModel {
  int? id;
  String? question;
  String? image;
  String? questionType;
  int? marks;
  double? negativeMarks;

  String? option1;
  String? option2;
  String? option3;
  String? option4;

  String? answer;
  String? solution;

  bool? isMcq;

  int? subjectId;
  int? testId;

  QuestionModel({
    this.id,
    this.question,
    this.image,
    this.questionType,
    this.marks,
    this.negativeMarks,
    this.option1,
    this.option2,
    this.option3,
    this.option4,
    this.answer,
    this.solution,
    this.isMcq,
    this.subjectId,
    this.testId,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json["PR_ID"] ?? "",
      question: json["PR_QUE_TEXT"] ?? "",
      image: json["PR_QUE_IMAGE"] ?? "",
      questionType: json["PR_QUESTION_TYPE"] ?? "",
      marks: json["PR_MARKS"] ?? "",
      negativeMarks: double.tryParse(json["PR_negetive_MARKS"].toString()) ?? 0,

      option1: json["PR_OPTION1"] ?? "",
      option2: json["PR_OPTION2"] ?? "",
      option3: json["PR_OPTION3"] ?? "",
      option4: json["PR_OPTION4"] ?? "",

      answer: json["PR_ANSWER"] ?? "",
      solution: json["PR_SOLUTIONS"] ?? "",

      isMcq: json["PR_IS_MCQ"] ?? "",

      subjectId: json["PR_SUBJECT"] ?? "",
      testId: json["PR_TEST"],
    );
  }
}

class SubjectQuestionModel {
  int? subjectId;
  String? subjectTitle;
  List<QuestionModel> questions;

  SubjectQuestionModel({
    this.subjectId,
    this.subjectTitle,
    required this.questions,
  });

  factory SubjectQuestionModel.fromJson(Map<String, dynamic> json) {
    return SubjectQuestionModel(
      subjectId: json["SUBJECT_ID"],
      subjectTitle: json["SUBJECT_TITLE"],
      questions: (json["QUESTIONS"] as List)
          .map((e) => QuestionModel.fromJson(e))
          .toList(),
    );
  }
}
