import '../mcq_view_page/question_palette_model.dart';

class SolutionModel {
  final List<QuestionModel> questions;

  /// questionId : selectedOption
  final Map<int, int> selectedAnswers;

  final int currentIndex;

  SolutionModel({
    required this.questions,
    required this.selectedAnswers,
    this.currentIndex = 0,
  });

  SolutionModel copyWith({
    List<QuestionModel>? questions,
    Map<int, int>? selectedAnswers,
    int? currentIndex,
  }) {
    return SolutionModel(
      questions: questions ?? this.questions,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}