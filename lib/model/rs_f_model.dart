class FormDataModel {
  String? prFormCode;
  dynamic prReqData;
  bool? prIsAdd;
  String? prApiUrl;
  bool? prIsFilter;
  bool? prIsImport;
  bool? prExport;

  FormDataModel({
    this.prFormCode,
    this.prReqData,
    this.prIsAdd,
    this.prApiUrl,
    this.prIsFilter,
    this.prIsImport,
    this.prExport,
  });

  factory FormDataModel.fromJson(Map<String, dynamic> json) => FormDataModel(
        prFormCode: json["PR_FORM_CODE"],
        prReqData: json["PR_REQ_DATA"],
        prIsAdd: json["PR_IS_ADD"],
        prApiUrl: json["PR_API_URL"],
        prIsFilter: json["PR_IS_FILTER"],
        prIsImport: json["PR_IS_IMPORT"],
        prExport: json["PR_IS_EXPORT"],
      );

  Map<String, dynamic> toJson() => {
        "PR_FORM_CODE": prFormCode,
        "PR_REQ_DATA": prReqData,
        "PR_IS_ADD": prIsAdd,
        "PR_API_URL": prApiUrl,
        "PR_IS_FILTER": prIsFilter,
        "PR_IS_IMPORT": prIsImport,
        "PR_EXPORT": prExport,
      };

  Map<String, dynamic> toEmpty() => {
        "PR_FORM_CODE": "",
        "PR_REQ_DATA": null,
        "PR_IS_ADD": false,
        "PR_API_URL": "",
        "PR_IS_FILTER": false,
        "PR_IS_IMPORT": false,
        "PR_EXPORT": false,
      };
}
