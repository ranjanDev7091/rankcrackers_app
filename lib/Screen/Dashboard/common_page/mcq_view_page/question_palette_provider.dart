import 'dart:async';

import '../../../../cbt_api/cbt_api.dart';
import '../../../../constants/rs_u.dart';
import 'question_palette_model.dart';

class QuestionProvider {
  Future<List<SubjectQuestionModel>> getQuestions({
    required Map<String, dynamic> requestData,
  }) async {
    final completer = Completer<List<SubjectQuestionModel>>();

    print("SAVE ANSWER REQUEST => $requestData");

    CbtRequest(
      url: RSUrls.questionList,
      data: requestData["CBT_REQUEST_DATA"],
    ).postRequest(
      beforeSend: () {},
      onSuccess: (response) {
        try {
          if (response["STATUS"] == "SUCCESS") {
            final List list = response["DATA"] ?? [];

            final data = list
                .map((e) => SubjectQuestionModel.fromJson(e))
                .toList();

            completer.complete(data);
          } else {
            completer.completeError(response["MESSAGE"]);
          }
        } catch (e) {
          completer.completeError(e);
        }
      },
      onError: (e) {
        completer.completeError(e);
      },
    );

    return completer.future;
  }

  Future<void> saveMcqAnswer({
    required Map<String, dynamic> requestData,
  }) async {
    final completer = Completer<void>();

    CbtRequest(url: RSUrls.saveAnswerMcq, data: requestData).postRequest(
      beforeSend: () {},
      onSuccess: (response) {
        print("SAVE ANSWER RESPONSE => $response");

        if (response["STATUS"] == "SUCCESS") {
          completer.complete();
        } else {
          completer.completeError(response["MESSAGE"]);
        }
      },
      onError: (e) {
        completer.completeError(e);
      },
    );

    return completer.future;
  }
}
