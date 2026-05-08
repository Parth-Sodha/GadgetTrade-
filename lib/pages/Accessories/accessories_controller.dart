import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/pages/Accessories/model/accessories_category_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:get/get.dart';

class AccessoriesController extends GetxController {
  final searchController = TextEditingController().obs;
  final accessoriesCategoryList = <AccessoriesCategory>[].obs;
  final filteredAccessoriesList = <AccessoriesCategory>[].obs;
  final _authRepository = Get.find<AuthRepository>();



  @override
  void onInit() {
    super.onInit();
    accessoriesCategoryApi();
    searchController.value.addListener(_filterProducts);

  }

  @override
  void onClose() {
    searchController.value.removeListener(_filterProducts);
    searchController.value.dispose();
    super.onClose();
  }

  void accessoriesCategoryApi() async {
    EasyLoading.show();
    try {
      var accessoriesCategoryResponse = await _authRepository.getAccessoriesCategory();

      EasyLoading.dismiss();
      if (accessoriesCategoryResponse.status == true) {
        accessoriesCategoryList.value = accessoriesCategoryResponse.accessoriesCategory ?? [];
        filteredAccessoriesList.value = accessoriesCategoryList.value;

      } else {
        snackBarError(Get.context!, accessoriesCategoryResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }

  void _filterProducts() {
    final query = searchController.value.text.toLowerCase();
    filteredAccessoriesList.value = accessoriesCategoryList.value.where((product) {
      final shopName = product.catName?.toLowerCase() ?? "";
      return shopName.contains(query);
    }).toList();
  }
}
