
import 'package:rank_crackers/model/rs_f_model.dart';

class ApiResponse<T> {
  T? resObject;
  bool isSuccess;
  bool updateRequired;
  FormDataModel? formDataModel;
  String errorCause;

  ApiResponse(
      {required this.isSuccess,
      this.resObject,
      required this.errorCause,
      this.formDataModel,
      this.updateRequired = false});
}
