import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class RxNullable<T> {
  Rx<T> setNull() => (null as T).obs;
}
class MethodUtils {



  static int getDeniedCount(Map<Permission, PermissionStatus> _permissionResp) {
    int _deniedPermissionCount = 0;
    _permissionResp.forEach((key, value) {
      if (!value.isGranted) {
        _deniedPermissionCount = _deniedPermissionCount + 1;
        return;
      }
    });
    return _deniedPermissionCount;
  }


  static Future<bool> isInternetPresent() async {
    try {
      var connectivityResult = await (Connectivity().checkConnectivity());
      if (connectivityResult[0] == ConnectivityResult.mobile) {
        return true;
      } else if (connectivityResult[0] == ConnectivityResult.wifi) {
        return true;
      } else {
        return false;
      }
    } on SocketException catch (_) {
      return false;
    }
  }


  static Future<String> createLocalDir(String folderName,
      {required bool isVisualAidPath}) async {
    //extract it to utility
    Directory savedDir;
    String _path;
    if (isVisualAidPath) {
      _path =
      "${await findLocalPath()}${Platform.pathSeparator}CBT${Platform.pathSeparator}VISUAL_AID${Platform
          .pathSeparator}$folderName";
    } else {
      _path =
      "${await findLocalPath()}${Platform.pathSeparator}CBO_SFA${Platform.pathSeparator}$folderName";
    }

    savedDir = Directory(_path);
    bool hasExisted = await savedDir.exists();
    if (!hasExisted) {
      savedDir.createSync(recursive: true);
    }
    return savedDir.path;
  }

  static Future<String> createDirAt(String folderName,
      {required Directory baseDIrectory}) async {
    //extract it to utility
    Directory savedDir;
    String path = baseDIrectory.path + Platform.pathSeparator + folderName;

    savedDir = Directory(path);
    bool hasExisted = await savedDir.exists();
    if (!hasExisted) {
      await savedDir.create(recursive: true);
    }
    return savedDir.path;
  }

  static Future<String> findLocalPath() async {
    final directory = Platform.isAndroid
        ? await getExternalStorageDirectory()
        : await getApplicationDocumentsDirectory();
    return directory!.path;
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isNotEmpty) {
      return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
    } else {
      return "";
    }
  }
}

extension StringCasingExtension on String {
  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';

  String get toTitleCase =>
      replaceAll(RegExp(' +'), ' ')
          .split(" ")
          .map((str) => str.toCapitalized())
          .join(" ");
}