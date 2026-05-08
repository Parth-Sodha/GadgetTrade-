import 'dart:convert';

import 'package:awesome_top_snackbar/awesome_top_snackbar.dart';
import 'package:dio/dio.dart';
import 'package:gadge_trade_plus/api_service/api_interceptor.dart';
import 'package:gadge_trade_plus/api_service/common_response.dart';
import 'package:gadge_trade_plus/enums/method_type.dart';
import 'package:gadge_trade_plus/main.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/storage_utils.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';


import 'api_constant.dart';

class DioClient extends GetxService {
  late Dio _dio = Dio(BaseOptions(baseUrl: ApiConstant.baseUrl))
    ..interceptors.add(ApiInterceptors());

  Future<DioClient> init() async {
    _dio = Dio(BaseOptions(baseUrl: ApiConstant.baseUrl))
      ..interceptors.add(ApiInterceptors());
    return this;
  }

  Future<Map<String, dynamic>?> request(String url, MethodType method,
      [dynamic params]) async {
    try {
      Response response;
      if (await checkConnectivity()) {
        if (method == MethodType.post) {
          response = await _dio.post(url, data: params);
        } else if (method == MethodType.delete) {
          response = await _dio.delete(url);
        } else if (method == MethodType.patch) {
          response = await _dio.patch(url);
        } else {
          response = await _dio.get(
            url,
          );
        }

        return response.data;
      } else {
        snackBarError(Get.context!, "Please Check Internet Connection");
        return null;
        // return {"message": "Please Check Internet Connection", "status": false};
      }
    } on DioException catch (dioError) {
      CommonResponse commonResponse = CommonResponse();
      if (dioError.response?.statusCode == 401) {
        StorageUtil.clearLoginData();
        Get.offAllNamed(Routes.login);
        if (dioError.response?.data != null) {
          commonResponse = commonResponseFromJson(json.encode(dioError.response!.data));
        }
        print(commonResponse.message);
        snackBarError(Get.context!, commonResponse.message ?? "Unknown error occurred");
      } else if (dioError.response?.statusCode == 500) {

        if (dioError.response?.data != null) {
          commonResponse = commonResponseFromJson(json.encode(dioError.response!.data));
        }
        print(commonResponse.message);
        snackBarError(Get.context!, commonResponse.message ?? "Unknown error occurred");
      }
      return {"message": dioError.response?.data["message"], "status": false};
    } catch (error) {
      return {"message": error.toString(), "status": false};
    }
  }

  Future<Map<String, dynamic>?> multipartRequest(
      String url, MethodType method, dynamic params) async {
    try {
      Response response;
      if (await checkConnectivity()) {
        response = await _dio.post(url,
            data: params,
            options: Options(headers: {
              "Content-Type": "multipart/form-data",
            }));
        return response.data;
      } else {
        snackBarError(Get.context!, "Please Check Internet Connection");
        return null;
        // return {"message": "Please Check Internet Connection", "status": false};
      }
    } on DioException catch (dioError) {
      CommonResponse commonResponse = CommonResponse();

      if (dioError.response?.statusCode == 401) {
        StorageUtil.clearLoginData();
        Get.offAllNamed(Routes.login);
        if (dioError.response?.data != null) {
          commonResponse = commonResponseFromJson(json.encode(dioError.response!.data));
        }
        print(commonResponse.message);
        snackBarError(Get.context!, commonResponse.message ?? "Unknown error occurred");
      } else if (dioError.response?.statusCode == 500) {
        if (dioError.response?.data != null) {
          commonResponse = commonResponseFromJson(json.encode(dioError.response!.data));
        }
        print(commonResponse.message);
        snackBarError(Get.context!, commonResponse.message ?? "Unknown error occurred");
      }
      return {"message": dioError.response?.data["message"], "status": false};
    } catch (error) {
      return {"message": error.toString(), "status": false};
    }
  }
/*

  Future<Map<String, dynamic>> multipartRequest(
      String url, MethodType method, dynamic params) async {
    try {
      Response response;
      if (await checkConnectivity()) {
        response = await _dio.post(url,
            data: params,
            options: Options(headers: {
              "Content-Type": "multipart/form-data",
            }));
        return response.data;
      } else {
        return {"message": translation(Get.context!).check_internet, "status": false};
      }
    } on DioException catch (dioError) {
      if (dioError.response?.statusCode == 401) {
        Get.offAllNamed(Routes.login);
        StorageUtil.clearLoginData();
        snackBarError(Get.context!, translation(Get.context!).session_expired);
      }
      return {"message": dioError.response?.data["message"], "status": false};
    } catch (error) {
      return {"message": error.toString(), "status": false};
    }
  }*/
}
