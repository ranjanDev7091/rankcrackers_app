class ShortVideoTypeModel {
  final String id;
  final String title;
  final Map<String, dynamic> rawJson;

  ShortVideoTypeModel({
    required this.id,
    required this.title,
    required this.rawJson,
  });

  factory ShortVideoTypeModel.fromJson(Map<String, dynamic> json) {
    return ShortVideoTypeModel(
      id: json["PR_ID"]?.toString() ?? "",
      title: json["PR_TITLE"]?.toString() ?? "Unknown",
      rawJson: json,
    );
  }
}

class ShortVideoModel {
  final int id;
  final String title;
  final String description;
  final String thumbnail;
  final String fileType;
  final String videoUrl;
  final String createdAt;
  bool isLiked;
  int likes;
  int comments;
  int shares;

  ShortVideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.fileType,
    required this.videoUrl,
    required this.createdAt,
    this.isLiked = false,
    this.likes = 120,
    this.comments = 45,
    this.shares = 10,
  });

  factory ShortVideoModel.fromJson(Map<String, dynamic> json) {
    return ShortVideoModel(
      id: json["PR_ID"] ?? 0,
      title: json["PR_TITLE"] ?? "No Title",
      description: json["PR_DESCRIPTION"] ?? "",
      thumbnail: json["PR_THUMBNAIL"] ?? "",
      fileType: json["PR_FILE_TYPE"]?.toString().toLowerCase() ?? "",
      videoUrl: json["PR_FILE_ATTACHMENT"] ?? "",
      createdAt: json["PR_CREATED_AT"] ?? "",
    );
  }
}