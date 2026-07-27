// class UserModel {
//   int? prUserId;
//   String? prName;
//   String? prCode;
//   String? prPassword;
//   PrOrganization? prOrganization;
//   Pr? prDepartment;
//   Pr? prDesignation;
//   dynamic prHeadquarter;
//   int? prReportingManager;
//   String? prEmail;
//   String? prPhone;
//   String? prOrgEmail;
//   String? prPin;
//   String? prImei;
//   String? prPhoneBrand;
//   String? prOs;
//   String? prAppVersion;
//   String? prBattery;
//   String? prToken;
//   String? prLocation;
//   String? prQrCode;
//   String? prQrCodeText;
//   String? prBarcode;
//   int? prStatus;
//   DateTime? prCreatedAt;
//   DateTime? prModifiedAt;
//   PrUserDetail? prUserDetail;
//   List<dynamic>? prUserAddress;
//
//   UserModel({
//     this.prUserId,
//     this.prName,
//     this.prCode,
//     this.prOrganization,
//     this.prDepartment,
//     this.prDesignation,
//     this.prHeadquarter,
//     this.prReportingManager,
//     this.prEmail,
//     this.prPhone,
//     this.prOrgEmail,
//     this.prPin,
//     this.prImei,
//     this.prPhoneBrand,
//     this.prOs,
//     this.prAppVersion,
//     this.prBattery,
//     this.prToken,
//     this.prLocation,
//     this.prQrCode,
//     this.prQrCodeText,
//     this.prBarcode,
//     this.prStatus,
//     this.prCreatedAt,
//     this.prModifiedAt,
//     this.prUserDetail,
//     this.prUserAddress,
//     this.prPassword="",
//   });
//
//   factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
//     prUserId: json["PR_USER_ID"],
//     prName: json["PR_NAME"],
//     prCode: json["PR_CODE"],
//     prEmail: json["PR_EMAIL"],
//     prPhone: json["PR_PHONE"],
//     prToken: json["PR_TOKEN"],
//
//     prOrganization: json["PR_ORGANIZATION"] == null ? null : PrOrganization.fromJson(json["PR_ORGANIZATION"]),
//     prDepartment: json["PR_DEPARTMENT"] == null ? null : Pr.fromJson(json["PR_DEPARTMENT"]),
//     prDesignation: json["PR_DESIGNATION"] == null ? null : Pr.fromJson(json["PR_DESIGNATION"]),
//     prHeadquarter: json["PR_HEADQUARTER"],
//     prReportingManager: json["PR_REPORTING_MANAGER"],
//
//     prOrgEmail: json["PR_ORG_EMAIL"],
//     prPin: json["PR_PIN"],
//     prImei: json["PR_IMEI"],
//     prPhoneBrand: json["PR_PHONE_BRAND"],
//     prOs: json["PR_OS"],
//     prAppVersion: json["PR_APP_VERSION"],
//     prBattery: json["PR_BATTERY"],
//
//     prLocation: json["PR_LOCATION"],
//     prQrCode: json["PR_QR_CODE"],
//     prQrCodeText: json["PR_QR_CODE_TEXT"],
//     prBarcode: json["PR_BARCODE"],
//     prStatus: json["PR_STATUS"],
//     prCreatedAt: json["PR_CREATED_AT"] == null ? null : DateTime.parse(json["PR_CREATED_AT"]),
//     prModifiedAt: json["PR_MODIFIED_AT"] == null ? null : DateTime.parse(json["PR_MODIFIED_AT"]),
//     prUserDetail: json["PR_USER_DETAIL"] == null ? null : PrUserDetail.fromJson(json["PR_USER_DETAIL"]),
//     prUserAddress: json["PR_USER_ADDRESS"] == null ? [] : List<dynamic>.from(json["PR_USER_ADDRESS"]!.map((x) => x)),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "PR_USER_ID": prUserId,
//     "PR_NAME": prName,
//     "PR_CODE": prCode,
//     "PR_ORGANIZATION": prOrganization?.toJson(),
//     "PR_DEPARTMENT": prDepartment?.toJson(),
//     "PR_DESIGNATION": prDesignation?.toJson(),
//     "PR_HEADQUARTER": prHeadquarter,
//     "PR_REPORTING_MANAGER": prReportingManager,
//     "PR_EMAIL": prEmail,
//     "PR_PHONE": prPhone,
//     "PR_ORG_EMAIL": prOrgEmail,
//     "PR_PIN": prPin,
//     "PR_IMEI": prImei,
//     "PR_PHONE_BRAND": prPhoneBrand,
//     "PR_OS": prOs,
//     "PR_APP_VERSION": prAppVersion,
//     "PR_BATTERY": prBattery,
//     "PR_TOKEN": prToken,
//     "PR_LOCATION": prLocation,
//     "PR_QR_CODE": prQrCode,
//     "PR_QR_CODE_TEXT": prQrCodeText,
//     "PR_BARCODE": prBarcode,
//     "PR_STATUS": prStatus,
//     "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
//     "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
//     "PR_USER_DETAIL": prUserDetail?.toJson(),
//     "PR_USER_ADDRESS": prUserAddress == null ? [] : List<dynamic>.from(prUserAddress!.map((x) => x)),
//   };
// }
//
// class Pr {
//   int? prDepartmentId;
//   String? prName;
//   String? prIcon;
//   String? prDescription;
//   int? prStatus;
//   DateTime? prCreatedAt;
//   dynamic prModifiedAt;
//   int? prDesignationId;
//   int? prOrgTypeId;
//
//   Pr({
//     this.prDepartmentId,
//     this.prName,
//     this.prIcon,
//     this.prDescription,
//     this.prStatus,
//     this.prCreatedAt,
//     this.prModifiedAt,
//     this.prDesignationId,
//     this.prOrgTypeId,
//   });
//
//   factory Pr.fromJson(Map<String, dynamic> json) => Pr(
//     prDepartmentId: json["PR_DEPARTMENT_ID"],
//     prName: json["PR_NAME"],
//     prIcon: json["PR_ICON"],
//     prDescription: json["PR_DESCRIPTION"],
//     prStatus: json["PR_STATUS"],
//     prCreatedAt: json["PR_CREATED_AT"] == null ? null : DateTime.parse(json["PR_CREATED_AT"]),
//     prModifiedAt: json["PR_MODIFIED_AT"],
//     prDesignationId: json["PR_DESIGNATION_ID"],
//     prOrgTypeId: json["PR_ORG_TYPE_ID"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "PR_DEPARTMENT_ID": prDepartmentId,
//     "PR_NAME": prName,
//     "PR_ICON": prIcon,
//     "PR_DESCRIPTION": prDescription,
//     "PR_STATUS": prStatus,
//     "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
//     "PR_MODIFIED_AT": prModifiedAt,
//     "PR_DESIGNATION_ID": prDesignationId,
//     "PR_ORG_TYPE_ID": prOrgTypeId,
//   };
// }
//
// class PrOrganization {
//   int? prOrganizationId;
//   Pr? prOrgType;
//   String? prDbName;
//   String? prDbPassword;
//   String? prDbUsername;
//   String? prSaltKey;
//   String? prToken;
//   String? prUanNo;
//   String? prName;
//   String? prCode;
//   String? prOwnerName;
//   String? prEmail;
//   String? prPhone;
//   String? prState;
//   String? prStateCode;
//   String? prLicenceNo;
//   String? prCategory;
//   String? prCnfGroup;
//   String? prLedgerAccount;
//   String? prLoginSequence;
//   String? prNoOfAdmin;
//   String? prUserLimit;
//   String? prImagePath;
//   String? prLanguage;
//   String? prReligion;
//   String? prDob;
//   String? prEmergencyContactNo;
//   String? prAadharNo;
//   String? prAadharFilePath;
//   String? prGstNo;
//   String? prCinNo;
//   String? prPanNo;
//   String? prPanFilePath;
//   String? prDlNo1;
//   String? prDlNo2;
//   String? prTinNo;
//   String? prFssaiNo;
//   String? prFssaiDate;
//   String? prMfgLicenceNo;
//   String? prImportLicenceNo;
//   String? prMewsFlash;
//   String? prBankName;
//   String? prBranchName;
//   String? prAccountNo;
//   String? prIfscCode;
//   String? prEsiApplicableInLast;
//   String? prEsiNo;
//   int? prStatus;
//   DateTime? prCreatedAt;
//   DateTime? prModifiedAt;
//   String? prModifiedBy;
//   List<PrOrganizationAddress>? prOrganizationAddress;
//   List<PrOrganizationDirector>? prOrganizationDirector;
//   List<dynamic>? prAuthorizedSignature;
//
//   PrOrganization({
//     this.prOrganizationId,
//     this.prOrgType,
//     this.prDbName,
//     this.prDbPassword,
//     this.prDbUsername,
//     this.prSaltKey,
//     this.prToken,
//     this.prUanNo,
//     this.prName,
//     this.prCode,
//     this.prOwnerName,
//     this.prEmail,
//     this.prPhone,
//     this.prState,
//     this.prStateCode,
//     this.prLicenceNo,
//     this.prCategory,
//     this.prCnfGroup,
//     this.prLedgerAccount,
//     this.prLoginSequence,
//     this.prNoOfAdmin,
//     this.prUserLimit,
//     this.prImagePath,
//     this.prLanguage,
//     this.prReligion,
//     this.prDob,
//     this.prEmergencyContactNo,
//     this.prAadharNo,
//     this.prAadharFilePath,
//     this.prGstNo,
//     this.prCinNo,
//     this.prPanNo,
//     this.prPanFilePath,
//     this.prDlNo1,
//     this.prDlNo2,
//     this.prTinNo,
//     this.prFssaiNo,
//     this.prFssaiDate,
//     this.prMfgLicenceNo,
//     this.prImportLicenceNo,
//     this.prMewsFlash,
//     this.prBankName,
//     this.prBranchName,
//     this.prAccountNo,
//     this.prIfscCode,
//     this.prEsiApplicableInLast,
//     this.prEsiNo,
//     this.prStatus,
//     this.prCreatedAt,
//     this.prModifiedAt,
//     this.prModifiedBy,
//     this.prOrganizationAddress,
//     this.prOrganizationDirector,
//     this.prAuthorizedSignature,
//   });
//
//   factory PrOrganization.fromJson(Map<String, dynamic> json) => PrOrganization(
//     prOrganizationId: json["PR_ORGANIZATION_ID"],
//     prOrgType: json["PR_ORG_TYPE"] == null ? null : Pr.fromJson(json["PR_ORG_TYPE"]),
//     prDbName: json["PR_DB_NAME"],
//     prDbPassword: json["PR_DB_PASSWORD"],
//     prDbUsername: json["PR_DB_USERNAME"],
//     prSaltKey: json["PR_SALT_KEY"],
//     prToken: json["PR_TOKEN"],
//     prUanNo: json["PR_UAN_NO"],
//     prName: json["PR_NAME"],
//     prCode: json["PR_CODE"],
//     prOwnerName: json["PR_OWNER_NAME"],
//     prEmail: json["PR_EMAIL"],
//     prPhone: json["PR_PHONE"],
//     prState: json["PR_STATE"],
//     prStateCode: json["PR_STATE_CODE"],
//     prLicenceNo: json["PR_LICENCE_NO"],
//     prCategory: json["PR_CATEGORY"],
//     prCnfGroup: json["PR_CNF_GROUP"],
//     prLedgerAccount: json["PR_LEDGER_ACCOUNT"],
//     prLoginSequence: json["PR_LOGIN_SEQUENCE"],
//     prNoOfAdmin: json["PR_NO_OF_ADMIN"],
//     prUserLimit: json["PR_USER_LIMIT"],
//     prImagePath: json["PR_IMAGE_PATH"],
//     prLanguage: json["PR_LANGUAGE"],
//     prReligion: json["PR_RELIGION"],
//     prDob: json["PR_DOB"],
//     prEmergencyContactNo: json["PR_EMERGENCY_CONTACT_NO"],
//     prAadharNo: json["PR_AADHAR_NO"],
//     prAadharFilePath: json["PR_AADHAR_FILE_PATH"],
//     prGstNo: json["PR_GST_NO"],
//     prCinNo: json["PR_CIN_NO"],
//     prPanNo: json["PR_PAN_NO"],
//     prPanFilePath: json["PR_PAN_FILE_PATH"],
//     prDlNo1: json["PR_DL_NO1"],
//     prDlNo2: json["PR_DL_NO2"],
//     prTinNo: json["PR_TIN_NO"],
//     prFssaiNo: json["PR_FSSAI_NO"],
//     prFssaiDate: json["PR_FSSAI_DATE"],
//     prMfgLicenceNo: json["PR_MFG_LICENCE_NO"],
//     prImportLicenceNo: json["PR_IMPORT_LICENCE_NO"],
//     prMewsFlash: json["PR_MEWS_FLASH"],
//     prBankName: json["PR_BANK_NAME"],
//     prBranchName: json["PR_BRANCH_NAME"],
//     prAccountNo: json["PR_ACCOUNT_NO"],
//     prIfscCode: json["PR_IFSC_CODE"],
//     prEsiApplicableInLast: json["PR_ESI_APPLICABLE_IN_LAST"],
//     prEsiNo: json["PR_ESI_NO"],
//     prStatus: json["PR_STATUS"],
//     prCreatedAt: json["PR_CREATED_AT"] == null ? null : DateTime.parse(json["PR_CREATED_AT"]),
//     prModifiedAt: json["PR_MODIFIED_AT"] == null ? null : DateTime.parse(json["PR_MODIFIED_AT"]),
//     prModifiedBy: json["PR_MODIFIED_BY"],
//     prOrganizationAddress: json["PR_ORGANIZATION_ADDRESS"] == null ? [] : List<PrOrganizationAddress>.from(json["PR_ORGANIZATION_ADDRESS"]!.map((x) => PrOrganizationAddress.fromJson(x))),
//     prOrganizationDirector: json["PR_ORGANIZATION_DIRECTOR"] == null ? [] : List<PrOrganizationDirector>.from(json["PR_ORGANIZATION_DIRECTOR"]!.map((x) => PrOrganizationDirector.fromJson(x))),
//     prAuthorizedSignature: json["PR_AUTHORIZED_SIGNATURE"] == null ? [] : List<dynamic>.from(json["PR_AUTHORIZED_SIGNATURE"]!.map((x) => x)),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "PR_ORGANIZATION_ID": prOrganizationId,
//     "PR_ORG_TYPE": prOrgType?.toJson(),
//     "PR_DB_NAME": prDbName,
//     "PR_DB_PASSWORD": prDbPassword,
//     "PR_DB_USERNAME": prDbUsername,
//     "PR_SALT_KEY": prSaltKey,
//     "PR_TOKEN": prToken,
//     "PR_UAN_NO": prUanNo,
//     "PR_NAME": prName,
//     "PR_CODE": prCode,
//     "PR_OWNER_NAME": prOwnerName,
//     "PR_EMAIL": prEmail,
//     "PR_PHONE": prPhone,
//     "PR_STATE": prState,
//     "PR_STATE_CODE": prStateCode,
//     "PR_LICENCE_NO": prLicenceNo,
//     "PR_CATEGORY": prCategory,
//     "PR_CNF_GROUP": prCnfGroup,
//     "PR_LEDGER_ACCOUNT": prLedgerAccount,
//     "PR_LOGIN_SEQUENCE": prLoginSequence,
//     "PR_NO_OF_ADMIN": prNoOfAdmin,
//     "PR_USER_LIMIT": prUserLimit,
//     "PR_IMAGE_PATH": prImagePath,
//     "PR_LANGUAGE": prLanguage,
//     "PR_RELIGION": prReligion,
//     "PR_DOB": prDob,
//     "PR_EMERGENCY_CONTACT_NO": prEmergencyContactNo,
//     "PR_AADHAR_NO": prAadharNo,
//     "PR_AADHAR_FILE_PATH": prAadharFilePath,
//     "PR_GST_NO": prGstNo,
//     "PR_CIN_NO": prCinNo,
//     "PR_PAN_NO": prPanNo,
//     "PR_PAN_FILE_PATH": prPanFilePath,
//     "PR_DL_NO1": prDlNo1,
//     "PR_DL_NO2": prDlNo2,
//     "PR_TIN_NO": prTinNo,
//     "PR_FSSAI_NO": prFssaiNo,
//     "PR_FSSAI_DATE": prFssaiDate,
//     "PR_MFG_LICENCE_NO": prMfgLicenceNo,
//     "PR_IMPORT_LICENCE_NO": prImportLicenceNo,
//     "PR_MEWS_FLASH": prMewsFlash,
//     "PR_BANK_NAME": prBankName,
//     "PR_BRANCH_NAME": prBranchName,
//     "PR_ACCOUNT_NO": prAccountNo,
//     "PR_IFSC_CODE": prIfscCode,
//     "PR_ESI_APPLICABLE_IN_LAST": prEsiApplicableInLast,
//     "PR_ESI_NO": prEsiNo,
//     "PR_STATUS": prStatus,
//     "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
//     "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
//     "PR_MODIFIED_BY": prModifiedBy,
//     "PR_ORGANIZATION_ADDRESS": prOrganizationAddress == null ? [] : List<dynamic>.from(prOrganizationAddress!.map((x) => x.toJson())),
//     "PR_ORGANIZATION_DIRECTOR": prOrganizationDirector == null ? [] : List<dynamic>.from(prOrganizationDirector!.map((x) => x.toJson())),
//     "PR_AUTHORIZED_SIGNATURE": prAuthorizedSignature == null ? [] : List<dynamic>.from(prAuthorizedSignature!.map((x) => x)),
//   };
// }
//
// class PrOrganizationAddress {
//   int? prId;
//   String? prAddressType;
//   String? prCountry;
//   String? prState;
//   String? prCity;
//   String? prPincode;
//   String? prAddress;
//   int? prOrganization;
//
//   PrOrganizationAddress({
//     this.prId,
//     this.prAddressType,
//     this.prCountry,
//     this.prState,
//     this.prCity,
//     this.prPincode,
//     this.prAddress,
//     this.prOrganization,
//   });
//
//   factory PrOrganizationAddress.fromJson(Map<String, dynamic> json) => PrOrganizationAddress(
//     prId: json["PR_ID"],
//     prAddressType: json["PR_ADDRESS_TYPE"],
//     prCountry: json["PR_COUNTRY"],
//     prState: json["PR_STATE"],
//     prCity: json["PR_CITY"],
//     prPincode: json["PR_PINCODE"],
//     prAddress: json["PR_ADDRESS"],
//     prOrganization: json["PR_ORGANIZATION"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "PR_ID": prId,
//     "PR_ADDRESS_TYPE": prAddressType,
//     "PR_COUNTRY": prCountry,
//     "PR_STATE": prState,
//     "PR_CITY": prCity,
//     "PR_PINCODE": prPincode,
//     "PR_ADDRESS": prAddress,
//     "PR_ORGANIZATION": prOrganization,
//   };
// }
//
// class PrOrganizationDirector {
//   int? prId;
//   String? prDirectorName;
//   String? prDinNo;
//   String? prAuthSign1;
//   String? prDirectorPhoto;
//   int? prOrganization;
//
//   PrOrganizationDirector({
//     this.prId,
//     this.prDirectorName,
//     this.prDinNo,
//     this.prAuthSign1,
//     this.prDirectorPhoto,
//     this.prOrganization,
//   });
//
//   factory PrOrganizationDirector.fromJson(Map<String, dynamic> json) => PrOrganizationDirector(
//     prId: json["PR_ID"],
//     prDirectorName: json["PR_DIRECTOR_NAME"],
//     prDinNo: json["PR_DIN_NO"],
//     prAuthSign1: json["PR_AUTH_SIGN1"],
//     prDirectorPhoto: json["PR_DIRECTOR_PHOTO"],
//     prOrganization: json["PR_ORGANIZATION"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "PR_ID": prId,
//     "PR_DIRECTOR_NAME": prDirectorName,
//     "PR_DIN_NO": prDinNo,
//     "PR_AUTH_SIGN1": prAuthSign1,
//     "PR_DIRECTOR_PHOTO": prDirectorPhoto,
//     "PR_ORGANIZATION": prOrganization,
//   };
// }
//
// class PrUserDetail {
//   int? id;
//   String? prFatherName;
//   String? prMotherName;
//   String? prSaltKey;
//   String? prBloodGroup;
//   String? prGender;
//   String? prHeight;
//   String? prBodyMark;
//   String? prLanguage;
//   String? prEmployeePhoto;
//   String? prReligion;
//   String? prCategory;
//   String? prQualification;
//   String? prMariedStatus;
//   String? prDob;
//   String? prMariageDate;
//   String? prEmergencyContactNo;
//   String? prAadharNo;
//   String? prAadharFront;
//   String? prAadharBack;
//   String? prPanNo;
//   String? prPanFront;
//   String? prPanBack;
//   String? prDlNo;
//   String? prDlFront;
//   String? prDlBack;
//   String? prPassportNo;
//   String? prPassportFront;
//   String? prPassportBack;
//   String? prPfNo;
//   String? prPfApplicableInLast;
//   String? prBankName;
//   String? prBranchName;
//   String? prBankAccountNo;
//   String? prIfscCode;
//   String? prAccountType;
//   String? prEsiNo;
//   String? prEsiApplicableInLast;
//   String? prSalary;
//   String? prSalaryStructure;
//   String? prDateOfJoining;
//   String? prProbationalDate;
//   String? prProbationalNoOfDays;
//   String? prSignature;
//   String? prSpecialization;
//   String? prOfferLetter;
//   String? prExperienceLetter;
//   String? prSalarySlip1;
//   String? prSalarySlip2;
//   String? prSalarySlip3;
//   int? prUser;
//
//   PrUserDetail({
//     this.id,
//     this.prFatherName,
//     this.prMotherName,
//     this.prSaltKey,
//     this.prBloodGroup,
//     this.prGender,
//     this.prHeight,
//     this.prBodyMark,
//     this.prLanguage,
//     this.prEmployeePhoto,
//     this.prReligion,
//     this.prCategory,
//     this.prQualification,
//     this.prMariedStatus,
//     this.prDob,
//     this.prMariageDate,
//     this.prEmergencyContactNo,
//     this.prAadharNo,
//     this.prAadharFront,
//     this.prAadharBack,
//     this.prPanNo,
//     this.prPanFront,
//     this.prPanBack,
//     this.prDlNo,
//     this.prDlFront,
//     this.prDlBack,
//     this.prPassportNo,
//     this.prPassportFront,
//     this.prPassportBack,
//     this.prPfNo,
//     this.prPfApplicableInLast,
//     this.prBankName,
//     this.prBranchName,
//     this.prBankAccountNo,
//     this.prIfscCode,
//     this.prAccountType,
//     this.prEsiNo,
//     this.prEsiApplicableInLast,
//     this.prSalary,
//     this.prSalaryStructure,
//     this.prDateOfJoining,
//     this.prProbationalDate,
//     this.prProbationalNoOfDays,
//     this.prSignature,
//     this.prSpecialization,
//     this.prOfferLetter,
//     this.prExperienceLetter,
//     this.prSalarySlip1,
//     this.prSalarySlip2,
//     this.prSalarySlip3,
//     this.prUser,
//   });
//
//   factory PrUserDetail.fromJson(Map<String, dynamic> json) => PrUserDetail(
//     id: json["id"],
//     prFatherName: json["PR_FATHER_NAME"],
//     prMotherName: json["PR_MOTHER_NAME"],
//     prSaltKey: json["PR_SALT_KEY"],
//     prBloodGroup: json["PR_BLOOD_GROUP"],
//     prGender: json["PR_GENDER"],
//     prHeight: json["PR_HEIGHT"],
//     prBodyMark: json["PR_BODY_MARK"],
//     prLanguage: json["PR_LANGUAGE"],
//     prEmployeePhoto: json["PR_EMPLOYEE_PHOTO"],
//     prReligion: json["PR_RELIGION"],
//     prCategory: json["PR_CATEGORY"],
//     prQualification: json["PR_QUALIFICATION"],
//     prMariedStatus: json["PR_MARIED_STATUS"],
//     prDob: json["PR_DOB"],
//     prMariageDate: json["PR_MARIAGE_DATE"],
//     prEmergencyContactNo: json["PR_EMERGENCY_CONTACT_NO"],
//     prAadharNo: json["PR_AADHAR_NO"],
//     prAadharFront: json["PR_AADHAR_FRONT"],
//     prAadharBack: json["PR_AADHAR_BACK"],
//     prPanNo: json["PR_PAN_NO"],
//     prPanFront: json["PR_PAN_FRONT"],
//     prPanBack: json["PR_PAN_BACK"],
//     prDlNo: json["PR_DL_NO"],
//     prDlFront: json["PR_DL_FRONT"],
//     prDlBack: json["PR_DL_BACK"],
//     prPassportNo: json["PR_PASSPORT_NO"],
//     prPassportFront: json["PR_PASSPORT_FRONT"],
//     prPassportBack: json["PR_PASSPORT_BACK"],
//     prPfNo: json["PR_PF_NO"],
//     prPfApplicableInLast: json["PR_PF_APPLICABLE_IN_LAST"],
//     prBankName: json["PR_BANK_NAME"],
//     prBranchName: json["PR_BRANCH_NAME"],
//     prBankAccountNo: json["PR_BANK_ACCOUNT_NO"],
//     prIfscCode: json["PR_IFSC_CODE"],
//     prAccountType: json["PR_ACCOUNT_TYPE"],
//     prEsiNo: json["PR_ESI_NO"],
//     prEsiApplicableInLast: json["PR_ESI_APPLICABLE_IN_LAST"],
//     prSalary: json["PR_SALARY"],
//     prSalaryStructure: json["PR_SALARY_STRUCTURE"],
//     prDateOfJoining: json["PR_DATE_OF_JOINING"],
//     prProbationalDate: json["PR_PROBATIONAL_DATE"],
//     prProbationalNoOfDays: json["PR_PROBATIONAL_NO_OF_DAYS"],
//     prSignature: json["PR_SIGNATURE"],
//     prSpecialization: json["PR_SPECIALIZATION"],
//     prOfferLetter: json["PR_OFFER_LETTER"],
//     prExperienceLetter: json["PR_EXPERIENCE_LETTER"],
//     prSalarySlip1: json["PR_SALARY_SLIP1"],
//     prSalarySlip2: json["PR_SALARY_SLIP2"],
//     prSalarySlip3: json["PR_SALARY_SLIP3"],
//     prUser: json["PR_USER"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "PR_FATHER_NAME": prFatherName,
//     "PR_MOTHER_NAME": prMotherName,
//     "PR_SALT_KEY": prSaltKey,
//     "PR_BLOOD_GROUP": prBloodGroup,
//     "PR_GENDER": prGender,
//     "PR_HEIGHT": prHeight,
//     "PR_BODY_MARK": prBodyMark,
//     "PR_LANGUAGE": prLanguage,
//     "PR_EMPLOYEE_PHOTO": prEmployeePhoto,
//     "PR_RELIGION": prReligion,
//     "PR_CATEGORY": prCategory,
//     "PR_QUALIFICATION": prQualification,
//     "PR_MARIED_STATUS": prMariedStatus,
//     "PR_DOB": prDob,
//     "PR_MARIAGE_DATE": prMariageDate,
//     "PR_EMERGENCY_CONTACT_NO": prEmergencyContactNo,
//     "PR_AADHAR_NO": prAadharNo,
//     "PR_AADHAR_FRONT": prAadharFront,
//     "PR_AADHAR_BACK": prAadharBack,
//     "PR_PAN_NO": prPanNo,
//     "PR_PAN_FRONT": prPanFront,
//     "PR_PAN_BACK": prPanBack,
//     "PR_DL_NO": prDlNo,
//     "PR_DL_FRONT": prDlFront,
//     "PR_DL_BACK": prDlBack,
//     "PR_PASSPORT_NO": prPassportNo,
//     "PR_PASSPORT_FRONT": prPassportFront,
//     "PR_PASSPORT_BACK": prPassportBack,
//     "PR_PF_NO": prPfNo,
//     "PR_PF_APPLICABLE_IN_LAST": prPfApplicableInLast,
//     "PR_BANK_NAME": prBankName,
//     "PR_BRANCH_NAME": prBranchName,
//     "PR_BANK_ACCOUNT_NO": prBankAccountNo,
//     "PR_IFSC_CODE": prIfscCode,
//     "PR_ACCOUNT_TYPE": prAccountType,
//     "PR_ESI_NO": prEsiNo,
//     "PR_ESI_APPLICABLE_IN_LAST": prEsiApplicableInLast,
//     "PR_SALARY": prSalary,
//     "PR_SALARY_STRUCTURE": prSalaryStructure,
//     "PR_DATE_OF_JOINING": prDateOfJoining,
//     "PR_PROBATIONAL_DATE": prProbationalDate,
//     "PR_PROBATIONAL_NO_OF_DAYS": prProbationalNoOfDays,
//     "PR_SIGNATURE": prSignature,
//     "PR_SPECIALIZATION": prSpecialization,
//     "PR_OFFER_LETTER": prOfferLetter,
//     "PR_EXPERIENCE_LETTER": prExperienceLetter,
//     "PR_SALARY_SLIP1": prSalarySlip1,
//     "PR_SALARY_SLIP2": prSalarySlip2,
//     "PR_SALARY_SLIP3": prSalarySlip3,
//     "PR_USER": prUser,
//   };
// }
//



// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);


// UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));
//
// String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  int? prUserId;
  String? prName;
  String? prUsername;
  String? prCode;
  String? prEmail;
  String? prPhone;
  String? prToken;
  String? prProfileImage;
  String? prPin;
  String? prImei;
  String? prPhoneBrand;
  String? prOs;
  String? prAppVersion;
  String? prBattery;
  String? prLocation;
  String? prQrCode;
  String? prQrCodeText;
  String? prBarcode;
  String? prAccountType;
  PrOrganization? prOrganization;
  PrOrganization? prDepartment;
  PrOrganization? prJobRole;
  String? prPassword;

  UserModel({
    this.prUserId,
    this.prName,
    this.prUsername,
    this.prCode,
    this.prEmail,
    this.prPhone,
    this.prToken,
    this.prProfileImage,
    this.prPin,
    this.prImei,
    this.prPhoneBrand,
    this.prOs,
    this.prAppVersion,
    this.prBattery,
    this.prLocation,
    this.prQrCode,
    this.prQrCodeText,
    this.prBarcode,
    this.prAccountType,
    this.prOrganization,
    this.prDepartment,
    this.prJobRole,
    this.prPassword="",
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    prUserId: json["PR_USER_ID"],
    prName: json["PR_NAME"],
    prUsername: json["PR_USERNAME"],
    prCode: json["PR_CODE"],
    prEmail: json["PR_EMAIL"],
    prPhone: json["PR_PHONE"],
    prToken: json["PR_TOKEN"],
    prProfileImage: json["PR_PROFILE_IMAGE"],
    prPin: json["PR_PIN"],
    prImei: json["PR_IMEI"],
    prPhoneBrand: json["PR_PHONE_BRAND"],
    prOs: json["PR_OS"],
    prAppVersion: json["PR_APP_VERSION"],
    prBattery: json["PR_BATTERY"],
    prLocation: json["PR_LOCATION"],
    prQrCode: json["PR_QR_CODE"],
    prQrCodeText: json["PR_QR_CODE_TEXT"],
    prBarcode: json["PR_BARCODE"],
    prAccountType: json["PR_ACCOUNT_TYPE"],
    prOrganization: json["PR_ORGANIZATION"] == null ? null : PrOrganization.fromJson(json["PR_ORGANIZATION"]),
    prDepartment: json["PR_DEPARTMENT"] == null ? null : PrOrganization.fromJson(json["PR_DEPARTMENT"]),
    prJobRole: json["PR_JOB_ROLE"] == null ? null : PrOrganization.fromJson(json["PR_JOB_ROLE"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_USER_ID": prUserId,
    "PR_NAME": prName,
    "PR_USERNAME": prUsername,
    "PR_CODE": prCode,
    "PR_EMAIL": prEmail,
    "PR_PHONE": prPhone,
    "PR_TOKEN": prToken,
    "PR_PROFILE_IMAGE": prProfileImage,
    "PR_PIN": prPin,
    "PR_IMEI": prImei,
    "PR_PHONE_BRAND": prPhoneBrand,
    "PR_OS": prOs,
    "PR_APP_VERSION": prAppVersion,
    "PR_BATTERY": prBattery,
    "PR_LOCATION": prLocation,
    "PR_QR_CODE": prQrCode,
    "PR_QR_CODE_TEXT": prQrCodeText,
    "PR_BARCODE": prBarcode,
    "PR_ACCOUNT_TYPE": prAccountType,
    "PR_ORGANIZATION": prOrganization?.toJson(),
    "PR_DEPARTMENT": prDepartment?.toJson(),
    "PR_JOB_ROLE": prJobRole?.toJson(),
  };
}

class PrOrganization {
  int? prId;
  String? prName;

  PrOrganization({
    this.prId,
    this.prName,
  });

  factory PrOrganization.fromJson(Map<String, dynamic> json) => PrOrganization(
    prId: json["PR_ID"],
    prName: json["PR_NAME"],
  );

  Map<String, dynamic> toJson() => {
    "PR_ID": prId,
    "PR_NAME": prName,
  };
}
