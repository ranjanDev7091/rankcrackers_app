class ProfileModel {
  final int id;
  final String name;
  final String code;
  final String email;
  final String phone;
  final String profileImage;
  final String organization;
  final String department;
  final String jobRole;
  final String city;
  final String gender;
  final String qualification;


  ProfileModel({
    this.id = 0,
    this.name = "",
    this.code = "",
    this.email = "",
    this.phone = "",
    this.profileImage = "",
    this.organization = "",
    this.department = "",
    this.jobRole = "",
    this.city = "",
    this.gender = "",
    this.qualification = "",
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json["PR_ID"] ?? 0,
      name: json["PR_NAME"] ?? "",
      code: json["PR_CODE"] ?? "",
      email: json["PR_EMAIL"] ?? "",
      phone: json["PR_PHONE"] ?? "",
      profileImage: json["PR_PROFILE_IMAGE"] ?? "",
      organization: json["PR_ORGANIZATION"] ?? "",
      department: json["PR_DEPARTMENT"] ?? "",
      jobRole: json["PR_JOB_ROLE"] ?? "",
      city: json["PR_CITY"] ?? "",
      gender: json["PR_GENDER"] ?? "",
      qualification: json["PR_QUALIFICATION"] ?? "",
    );
  }
}