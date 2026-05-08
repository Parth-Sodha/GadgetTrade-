import 'dart:convert';

import 'package:awesome_top_snackbar/awesome_top_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;


import '../main.dart';

abstract class ApiService {
  static const commonHeader = {
    'username': '',
    'password': '',
    // 'Authorization': 'Basic YWRtaW46bXVzRCB3aDE2IDdGTTEgdjgxcSBtbzZJIEUxV2c='
  };

  static Future<dynamic> callGetApi(
      String endPoint, BuildContext? context, Function? onError) async {
    print("ApiService GET Api: ${endPoint}");
    print("ApiService Api Header: $commonHeader");

    var response = await http.get(Uri.parse(ApiConstant.baseUrl + endPoint),
        headers: commonHeader);
    // await http.get(Uri.parse(BASE_URL + endPoint), headers: commonHeader);

    print("ApiService GET Response Code : ${response.statusCode}");
    print("ApiService GET Response : ${json.decode(response.body)}");
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      if (onError != null) {
        onError();
      } else {
        openAndCloseLoadingDialog(false);
        awesomeTopSnackbar(
            Get.context!, translation(Get.context!).something_went_wrong);
      }
      return null;
    }
  }

  static Future<dynamic> callPostApi(
      String endPoint, Map<String, String> params, Function? onError) async {
    print("ApiService Post Api: ${endPoint}");
    print("ApiService Api Header: $commonHeader");
    print("ApiService Api Params: ${jsonEncode(params)}");

    var response = await http.post(Uri.parse(ApiConstant.baseUrl + endPoint),
        headers: commonHeader, body: params);

    print("ApiService Post Response Code : ${response.statusCode}");
    print("ApiService Post Response : ${json.decode(response.body)}");
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      if (onError != null) {
        onError();
      } else {
        openAndCloseLoadingDialog(false);
        awesomeTopSnackbar(
            Get.context!, translation(Get.context!).something_went_wrong);
      }
      return null;
    }
  }
}
