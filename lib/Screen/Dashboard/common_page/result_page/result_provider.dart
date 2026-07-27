// import 'dart:convert';
//
// import 'package:http/http.dart' as http;
//
// import '../../../../constants/rs_u.dart';
// import 'result_model.dart';
//
// class ResultProvider {
//
//   Future<ResultModel?> getResult({
//     required String token,
//     required int testId,
//   }) async {
//
//     try {
//
//       final body = {
//         "CBT_REQUEST_DATA": {
//           "PR_TOKEN": token,
//           "PR_TEST_ID": testId,
//         }
//       };
//
//       final response = await http.post(
//         Uri.parse(RSUrls.testResult),
//         headers: {
//           "Content-Type": "application/json",
//         },
//         body: jsonEncode(body),
//       );
//
//       if (response.statusCode == 200) {
//
//         final json = jsonDecode(response.body);
//
//         if (json["STATUS"] == "SUCCESS") {
//
//           return ResultModel.fromJson(json["DATA"]);
//
//         }
//
//       }
//
//     } catch (e) {
//       print("Result API Error : $e");
//     }
//
//     return null;
//   }
// }
import '../../../../cbt_api/cbt_api.dart';
import '../../../../constants/rs_u.dart';
import 'result_model.dart';

class ResultProvider {

  void getResult({

    required String token,
    required int testId,

    required Function(ResultModel data) onSuccess,
    required Function(dynamic error) onError,

  }) {

    CbtRequest(

      url: RSUrls.testResult,

      data: {

        "PR_TOKEN": token,

        "PR_TEST_ID": testId,

      },

    ).postRequest(

      beforeSend: () {},

      onSuccess: (data) {

        if (data["STATUS"] == "SUCCESS") {

          onSuccess(
            ResultModel.fromJson(
              data["DATA"],
            ),
          );

        } else {

          onError(data["MESSAGE"]);

        }

      },

      onError: onError,

    );

  }

}