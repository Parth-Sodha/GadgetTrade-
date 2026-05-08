import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:gadge_trade_plus/utils/storage_utils.dart';
import 'package:gadge_trade_plus/utils/validator.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final phoneController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  final _authRepository = Get.find<AuthRepository>();

  void loginValid() {
    if (Validator().checkEmptyString(phoneController.value.text.trim())) {
      snackBarError(Get.context!, translation(Get.context!).empty_phone_number);
    } else if (Validator().checkEmptyString(passwordController.value.text.trim())) {
      snackBarError(Get.context!, translation(Get.context!).empty_password);
    } else {
      loginApi();
    }
  }

  void loginApi() async {
    EasyLoading.show();
    try {
      var loginResponse = await _authRepository.doLogin(
        mobile: phoneController.value.text,
        password: passwordController.value.text,
      );

      EasyLoading.dismiss();
      if (loginResponse.status == true) {

        StorageUtil.setData(StorageUtil.keyToken, loginResponse.token);
        StorageUtil.setData(StorageUtil.cKeyIsLogin, true);
        StorageUtil.setData(StorageUtil.keyLoginData,
            jsonEncode(loginResponse.userDetail!.toJson()));


        Get.toNamed(Routes.homePage);
      } else {
        snackBarError(Get.context!, loginResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }
}
