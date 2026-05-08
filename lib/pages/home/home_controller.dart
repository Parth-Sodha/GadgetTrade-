import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/common_model/products_reponse.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';
import 'package:gadge_trade_plus/pages/home/model/home_response.dart';
import 'package:gadge_trade_plus/pages/login/model/login_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:gadge_trade_plus/utils/storage_utils.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final searchController = TextEditingController().obs;

  final _authRepository = Get.find<AuthRepository>();

  final companyList = <CompanyList>[].obs;

  final sliderList = <SliderList>[].obs;
  final productsList = <ProductData>[].obs;
  final vendorsList = <Vendor>[].obs;
  final servicesList = <Service>[].obs;
  final userName = "".obs;
  final address = "".obs;
  final userProfile = "".obs;

  @override
  void onInit()async {
    super.onInit();
    homeApi();

    String? loginDataJson2 = await StorageUtil.getData(StorageUtil.keyLoginData);
    if (loginDataJson2 != null) {
      UserDetail loginData = UserDetail.fromJson(jsonDecode(loginDataJson2));
      userName.value = loginData.userName??"";
      address.value = loginData.address??"";
      userProfile.value = loginData.userProfile??"";
      print("userProfile==> ${ApiConstant.imageBaseUrl}""${userProfile ?? " "} ");
    } else {
      print('Login data not found.');
    }
  }

  void homeApi() async {
    EasyLoading.show();
    try {
      var homeResponse = await _authRepository.getHome();

      EasyLoading.dismiss();
      if (homeResponse.status == true) {
        sliderList.value = homeResponse.slider ?? [];
        companyList.value = homeResponse.companyList ?? [];
        productsList.value = homeResponse.products ?? [];
        vendorsList.value = homeResponse.vendors ?? [];
        servicesList.value = homeResponse.services ?? [];

      } else {
        snackBarError(Get.context!, homeResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }

  void companyApi() async {
    EasyLoading.show();
    try {
      var companyResponse = await _authRepository.getCompany();

      EasyLoading.dismiss();
      if (companyResponse.status == true) {
        companyList.value = companyResponse.companyList ?? [];
      } else {
        snackBarError(Get.context!, companyResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }
  void logoutApi() async {
    EasyLoading.show();
    try {
      var logoutResponse = await _authRepository.logout();

      EasyLoading.dismiss();
      if (logoutResponse.status == true) {
        StorageUtil.setData(StorageUtil.cKeyIsLogin, false);
        Get.offAllNamed(Routes.login);
        snackBarSuccess(Get.context!, logoutResponse.message??"");
      } else {
        snackBarError(Get.context!, logoutResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }
}
