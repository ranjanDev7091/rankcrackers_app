class ResultModel {
  final int id;
  final int totalQuestions;
  final double totalMarks;
  final int attemptedQuestions;
  final int reAttemptedCount;
  final int correctAnswers;
  final int wrongAnswers;
  final double marksObtained;
  final double percentage;
  final String startTime;
  final String submitTime;
  final bool isSubmitted;
  final bool status;
  final int testId;
  final int accountId;
  final double accuracy;
  final double negativeMarks;
  final int skipped;
  final double score;

  ResultModel({
    required this.id,
    required this.totalQuestions,
    required this.totalMarks,
    required this.attemptedQuestions,
    required this.reAttemptedCount,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.marksObtained,
    required this.percentage,
    required this.startTime,
    required this.submitTime,
    required this.isSubmitted,
    required this.status,
    required this.testId,
    required this.accountId,
    required this.accuracy,
    required this.negativeMarks,
    required this.skipped,
    required this.score,
  });

  factory ResultModel.fromJson(Map<String, dynamic> json) {
    return ResultModel(
      id: json["PR_ID"] ?? 0,
      totalQuestions: json["PR_TOTAL_QUESTIONS"] ?? 0,
      totalMarks: (json["PR_TOTAL_MARKS"] ?? 0).toDouble(),
      attemptedQuestions: json["PR_ATTEMPTED_QUESTIONS"] ?? 0,
      //reAttemptedCount: json["PR_RE_ATTEMPTED"] ?? 0,
      reAttemptedCount: json["PR_ATTEMPT_TEST"] ?? 0,
      correctAnswers: json["PR_CORRECT_ANSWERS"] ?? 0,
      wrongAnswers: json["PR_WRONG_ANSWERS"] ?? 0,
      marksObtained: (json["PR_MARKS_OBTAINED"] ?? 0).toDouble(),
      percentage: (json["PR_PERCENTAGE"] ?? 0).toDouble(),
      startTime: json["PR_START_TIME"] ?? "",
      submitTime: json["PR_SUBMIT_TIME"] ?? "",
      isSubmitted: json["PR_IS_SUBMITTED"] ?? false,
      status: json["PR_STATUS"] ?? false,
      testId: json["PR_TEST"] ?? 0,
      accountId: json["PR_ACCOUNT"] ?? 0,
      accuracy: (json["Accuracy"] ?? 0).toDouble(),
      negativeMarks:(json["PR_NEGATIVE_MARKS"] ?? 0).toDouble(),
      skipped: json["Skipped"] ?? 0,
      score: (json["PR_SCORE"] ?? 0).toDouble(),

    );
  }
}