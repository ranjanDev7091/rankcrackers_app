

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get_connect/connect.dart';
import 'package:get_ip_address/get_ip_address.dart';

class CbtRequest extends GetConnect {
  final String url;
  final bool isStandredData;
  final Map<String, dynamic> data;

  CbtRequest({
    required this.url,
    required this.data,
    this.isStandredData = true,
  });

  Dio _dio() {

    // Put your authorization token here
    return Dio(BaseOptions(
        connectTimeout: Duration(minutes: 2),
        receiveTimeout: Duration(minutes: 2),
        followRedirects: true,
        headers: {
          "Content-Type": "application/json",
          "Access-Control-Allow-Origin": "*",
          'X-Requested-With': 'XMLHttpRequest',
          // Required for CORS support to work
          "Access-Control-Allow-Credentials": true,
          // Required for cookies, authorization headers with HTTPS
          "Access-Control-Allow-Headers":
              "Origin,Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token,locale",
          "Access-Control-Allow-Methods": "POST,OPTIONS",
        }));
  }

  void getApi({
    required Function() beforeSend,
    required Function(dynamic data) onSuccess,
    required Function(dynamic error) onError,
  }) {
    _dio().get(this.url, queryParameters: this.data).then((res) {
      onSuccess(res.data);
    }).catchError((error) {
      onError(error);
    });
  }

  Future<void> postRequest({
    required Function() beforeSend,
    required Function(dynamic data) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    _dio()
        .post(this.url,
            data: isStandredData
                ? await getRequestData()
                : json.encode(data))
        .then((res) async {
      // if(res.data["STATUS"]=="UNAUTHORIZED"){
      //   await prefHandler.clearPref();
      //   prefHandler.setLogIn(false);
      //   CodeBrightSnack.showSnack(title: "Alert!!",message: res.data["MESSAGE"],contentType: ContentType.failure);
      //   Get.offAllNamed(Routes.SPLASH);
      // }else{
      onSuccess(res.data);
      // }
        }).catchError((error) {
      onError(error);
    });
  }

  void postApi({
    required Function() beforeSend,
    required Function(dynamic data) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    final response = await httpClient
        .post(this.url,
            body: isStandredData ? await getRequestData() : data )
        .then((res) {
      // if (res.hasError) onError(error);
      onSuccess(res.body);
    }).catchError((error) {
      onError(error);
    });
    if (response?.hasError == null) return null;
    return response.body;
  }

  getRequestData() async {
    var ipAddress = IpAddress(type: RequestType.json);
    // dynamic ipAddressData = await ipAddress.getIpAddress();

    return {
      "CBT_REQUEST_DATA": data,
      "CBT_TRACKING_DATA": {
        "PR_LOCATION": "New Delhi - 110096",
        // "PR_IP_ADDRES": ipAddressData,
        "PR_IP_ADDRESS": "ipAddressData",
        "PR_LAT_LONG": "",
        "PR_BATTERY": "",
        "PR_OS": "os",
        "PR_PHONE_BRAND": "abc",
        "PR_KM": "",
        "PR_ACTIVITY_TYPE": "aa"
      }
    };
  }

}
