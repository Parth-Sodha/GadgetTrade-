import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:gadge_trade_plus/utils/validator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SignupController extends GetxController {
  final phoneController = TextEditingController().obs;
  final nameController = TextEditingController().obs;
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  final confirmPasswordController = TextEditingController().obs;
  final picker = ImagePicker();
  final fileImage = File("").obs;

  final _authRepository = Get.find<AuthRepository>();

  void signupValid() {
    if (Validator().checkEmptyString(nameController.value.text.trim())) {
      snackBarError(Get.context!, translation(Get.context!).empty_name);
    } else if (Validator().checkEmptyString(phoneController.value.text.trim())) {
      snackBarError(Get.context!, translation(Get.context!).empty_phone_number);
    } else if (Validator().checkEmptyString(emailController.value.text.trim())) {
      snackBarError(Get.context!, translation(Get.context!).empty_email);
    } else if (!Validator().isValidEmail(emailController.value.text)) {
      snackBarError(Get.context!, translation(Get.context!).valid_email);
    } else if (Validator().checkEmptyString(passwordController.value.text.trim())) {
      snackBarError(Get.context!, translation(Get.context!).empty_password);
    } else if (passwordController.value.text.length < 7) {
      snackBarError(Get.context!, translation(Get.context!).limit_passwords);
    } else if (Validator().checkEmptyString(confirmPasswordController.value.text.trim())) {
      snackBarError(Get.context!, translation(Get.context!).empty_confirm_password);
    } else if (confirmPasswordController.value.text.length < 7) {
      snackBarError(Get.context!, translation(Get.context!).limit_confirm_passwords);
    } else if (passwordController.value.text.trim() != confirmPasswordController.value.text.trim()) {
      snackBarError(Get.context!, translation(Get.context!).match_passwords);
    } else {
      signupApi();
    }
  }

  void signupApi() async {
    EasyLoading.show();
    try {
      var signupResponse = await _authRepository.doSignup(
        userName: nameController.value.text,
        mobileNumber: phoneController.value.text,
        email: emailController.value.text,
        password: passwordController.value.text,
        profile: fileImage.value
      );

      EasyLoading.dismiss();
      if (signupResponse.status == true) {
        Get.offAllNamed(Routes.login);
      } else {
        snackBarError(Get.context!, signupResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }

  Future getImage(
    BuildContext context,
    ImageSource source,
  ) async {
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      fileImage.value = File(pickedFile.path);
    } else {
      print('No image selected.');
    }
  }
}
