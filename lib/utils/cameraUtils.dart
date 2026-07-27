//
// import 'dart:io';
//
// import 'package:image_picker/image_picker.dart';
//
// class CameraUtils {
//   Future<String?> getImage(
//       {ImageSource source = ImageSource.camera,
//         required CameraDevice cameraDevice}) async {
//     return _captureImagePlatformWise(source, cameraDevice);
//   }
//
//   Future<ImgPickHolder> getImageAndUpload(
//       {ImageSource source = ImageSource.camera,
//         required CameraDevice cameraDevice,
//         required String url}) async {
//     bool isImageUploaded = false;
//     ImageUploadResponse? imgWebUrl;
//     final imgPath = await getImage(source: source, cameraDevice: cameraDevice);
//     if (imgPath != null) {
//       imgWebUrl =
//       await uploadImage2Server(destinationUrl: url, localPath: imgPath,fileImg: XFile(imgPath));
//       if (imgWebUrl != null) {
//         isImageUploaded = true;
//       }
//     }
//
//     return ImgPickHolder(imgPath,
//         imgFile: imgPath != null ? File(imgPath) : null,
//         imgWebUrl: imgWebUrl!.url ?? "",
//         fileName: imgWebUrl.filename ?? "",
//         isUploaded: isImageUploaded);
//   }
//
//   Future<String?> _captureImagePlatformWise(
//       ImageSource source, CameraDevice cameraDevice) async {
//     String? img;
//     try {
//       img = await _captureImageFromPlugin(source, cameraDevice);
//     } on Exception catch (e) {
//       CodeBrightSnack.showSnack(
//           message: "No Camera found",
//           title: "Alert!!",
//           contentType: ContentType.warning
//       );
//     }
//     return img;
//   }
//
//   Future<String?> _captureImageFromPlugin(
//       ImageSource source, CameraDevice cameraDevice) async {
//     final _picker = ImagePicker();
//     try {
//       final pickedFile = await _picker.pickImage(
//         source: source,
//         preferredCameraDevice: cameraDevice,
//       );
//       return pickedFile?.path;
//     } catch (e) {
//       CodeBrightSnack.showSnack(
//           message: "ERROR Capturing Image $e",
//           title: "Alert!!",
//           contentType: ContentType.warning);
//       return null;
//     }
//   }
//
// //---------------------Upload image to server--------------------------
//   Future<ImageUploadResponse?> uploadImage2Server({
//     required String destinationUrl,
//     String uploadPath="",
//     required String localPath,
//     String? module,
//     required XFile fileImg
//   }) async {
//     NRequest networkRequest = NRequest();
//     final imgResp = await networkRequest.uploadFile(
//         finalUrl2Hit: destinationUrl,
//         uploadPath:uploadPath,
//         companyCode: "",
//         connectionHeader: {},
//         fileLocalPath: localPath,
//         fileImg:fileImg,
//         module: module);
//     if (imgResp['STATUS'] == 'SUCCESS') {
//       return ImageUploadResponse(
//           filename: imgResp['DATA']['PR_FILE'],
//           url: ApiUrls.base_url_web(imgResp['DATA']['PR_FILE']));
//     } else {
//       return null;
//     }
//   }
// }