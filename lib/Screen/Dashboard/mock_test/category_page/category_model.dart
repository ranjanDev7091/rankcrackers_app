class CategoryModel {
  int? prId;
  String? prTitle;
  String? prImage;

  CategoryModel({
    this.prId,
    this.prTitle,
    this.prImage,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      prId: json["PR_ID"],
      prTitle: json["PR_TITLE"] ?? "",
      prImage: json["PR_IMAGE"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "PR_ID": prId,
      "PR_TITLE": prTitle,
      "PR_IMAGE": prImage,
    };
  }
}