import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gadge_trade_plus/pages/login/model/login_response.dart';
import 'package:gadge_trade_plus/utils/storage_utils.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  final loginData = UserDetail().obs;
  final isEdit = false.obs;
  final picker = ImagePicker();
  final fileImage = File("").obs;
  final nameController = TextEditingController().obs;
  final phoneController = TextEditingController().obs;
  final emailController = TextEditingController().obs;
  final addressController = TextEditingController().obs;



  @override
  void onInit() async {
    super.onInit();
    String? loginDataJson2 = await StorageUtil.getData(StorageUtil.keyLoginData);
    if (loginDataJson2 != null) {
      loginData.value = UserDetail.fromJson(jsonDecode(loginDataJson2));

      phoneController.value.text =  loginData.value.userMobile??"";
      nameController.value.text =  loginData.value.userName??"";
      emailController.value.text =  loginData.value.userEmail??"";
      addressController.value.text =  loginData.value.address??"";
    } else {
      print('Login data not found.');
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
