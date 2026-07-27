class TestAnalysisModel {
  String? status;
  String? message;
  int? pageCount;
  TestAnalysisData? data;

  TestAnalysisModel({
    this.status,
    this.message,
    this.pageCount,
    this.data,
  });

  TestAnalysisModel.fromJson(Map<String, dynamic> json) {
    status = json["STATUS"];
    message = json["MESSAGE"];
    pageCount = json["PAGE_COUNT"];
    data = json["DATA"] != null
        ? TestAnalysisData.fromJson(json["DATA"])
        : null;
  }
}

class TestAnalysisData {
  int? totalTests;
  double? averageScore;
  double? overallAccuracy;
  String? strongestSubject;
  String? weakestSubject;
  String? recommendation;

  List<SubjectAnalysis>? subjectAnalysis;
  List<WeeklyPerformance>? weeklyPerformance;
  List<MonthlyReport>? monthlyReport;

  TestAnalysisData({
    this.totalTests,
    this.averageScore,
    this.overallAccuracy,
    this.subjectAnalysis,
    this.weeklyPerformance,
    this.monthlyReport,
    this.weakestSubject,
    this.strongestSubject,
    this.recommendation
  });

  TestAnalysisData.fromJson(Map<String, dynamic> json) {
    totalTests = json["TOTAL_TESTS"];
    averageScore = (json["AVERAGE_SCORE"] ?? 0).toDouble();
    overallAccuracy = (json["OVERALL_ACCURACY"] ?? 0).toDouble();
    strongestSubject = json["STRONGEST_SUBJECT"];
    weakestSubject = json["WEAKEST_SUBJECT"];
    recommendation = json["RECOMMENDATION"];

    if (json["SUBJECT_ANALYSIS"] != null) {
      subjectAnalysis = <SubjectAnalysis>[];
      json["SUBJECT_ANALYSIS"].forEach((v) {
        subjectAnalysis!.add(SubjectAnalysis.fromJson(v));
      });
    }

    if (json["WEEKLY_PERFORMANCE"] != null) {
      weeklyPerformance = <WeeklyPerformance>[];
      json["WEEKLY_PERFORMANCE"].forEach((v) {
        weeklyPerformance!.add(WeeklyPerformance.fromJson(v));
      });
    }

    if (json["MONTHLY_REPORT"] != null) {
      monthlyReport = <MonthlyReport>[];
      json["MONTHLY_REPORT"].forEach((v) {
        monthlyReport!.add(MonthlyReport.fromJson(v));
      });
    }
  }
}

class SubjectAnalysis {
  int? subjectId;
  String? subjectTitle;
  int? totalQuestions;
  int? correctAnswers;
  int? wrongAnswers;
  double? accuracy;

  SubjectAnalysis.fromJson(Map<String, dynamic> json) {
    subjectId = json["SUBJECT_ID"];
    subjectTitle = json["SUBJECT_TITLE"];
    totalQuestions = json["TOTAL_QUESTIONS"];
    correctAnswers = json["CORRECT_ANSWERS"];
    wrongAnswers = json["WRONG_ANSWERS"];
    accuracy = (json["ACCURACY"] ?? 0).toDouble();
  }
}

class WeeklyPerformance {
  String? date;
  String? day;
  int? totalTests;
  double? averageScore;
  int? totalQuestions;
  int? correctAnswers;
  int? wrongAnswers;
  double? accuracy;

  WeeklyPerformance.fromJson(Map<String, dynamic> json) {
    date = json["DATE"];
    day = json["DAY"];
    totalTests = json["TOTAL_TESTS"];
    averageScore = (json["AVERAGE_SCORE"] ?? 0).toDouble();
    totalQuestions = json["TOTAL_QUESTIONS"];
    correctAnswers = json["CORRECT_ANSWERS"];
    wrongAnswers = json["WRONG_ANSWERS"];
    accuracy = (json["ACCURACY"] ?? 0).toDouble();
  }
}

class MonthlyReport {
  String? month;
  int? totalTests;
  double? averageScore;
  int? totalQuestions;
  int? correctAnswers;
  int? wrongAnswers;
  double? accuracy;

  MonthlyReport.fromJson(Map<String, dynamic> json) {
    month = json["MONTH"];
    totalTests = json["TOTAL_TESTS"];
    averageScore = (json["AVERAGE_SCORE"] ?? 0).toDouble();
    totalQuestions = json["TOTAL_QUESTIONS"];
    correctAnswers = json["CORRECT_ANSWERS"];
    wrongAnswers = json["WRONG_ANSWERS"];
    accuracy = (json["ACCURACY"] ?? 0).toDouble();
  }
}