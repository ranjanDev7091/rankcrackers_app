class QuestionModel {
  final int id;
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;
  int? selectedOptionIndex;
  bool isMarkedForReview;

  QuestionModel({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
    this.selectedOptionIndex,
    this.isMarkedForReview = false,
  });

  // API JSON serialization ke liye factory method
  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] ?? 0,
      questionText: json['question_text'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctOptionIndex: json['correct_option'] ?? 0,
    );
  }
}