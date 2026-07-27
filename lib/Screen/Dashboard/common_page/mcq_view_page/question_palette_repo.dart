import 'question_palette_model.dart';
import 'question_palette_provider.dart';

class QuestionRepo {
  final QuestionProvider provider = QuestionProvider();

  Future<List<SubjectQuestionModel>> getQuestions({
    required Map<String, dynamic> requestData,
  }) {
    return provider.getQuestions(requestData: requestData);
  }

  Future<void> saveMcqAnswer({
    required Map<String, dynamic> requestData,
  }) {
    return provider.saveMcqAnswer(requestData: requestData);
  }
}
