class SubCategoryModel {
  int? prId;
  String? prTitle;
  String? prImage;
  int? prCategory;
  String? subCategoryId;

  SubCategoryModel({
    this.prId,
    this.prTitle,
    this.prImage,
    this.prCategory,
    this.subCategoryId
  });

  factory SubCategoryModel.fromJson(
      Map<String, dynamic> json) {
    return SubCategoryModel(
      prId: json["PR_ID"],
      prTitle: json["PR_TITLE"] ?? "",
      prImage: json["PR_IMAGE"] ?? "",
      prCategory: json["PR_CATEGORY"],

    );
  }

  Map<String, dynamic> toJson() {
    return {
      "PR_ID": prId,
      "PR_TITLE": prTitle,
      "PR_IMAGE": prImage,
      "PR_CATEGORY": prCategory,
    };
  }
}