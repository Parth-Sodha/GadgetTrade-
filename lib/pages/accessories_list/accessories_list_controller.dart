import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/common_model/products_reponse.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:get/get.dart';

class AccessoriesListController extends GetxController{
  final searchController = TextEditingController().obs;

  final _authRepository = Get.find<AuthRepository>();
  final allProductList = <ProductData>[].obs;
  final catId = 0.obs;
  final filteredProductsList = <ProductData>[].obs;

  @override
  void onInit() {
    super.onInit();
    catId.value = Get.arguments ?? 0;
    searchController.value.addListener(_filterProducts);

    productApi();
  }

  @override
  void onClose() {
    searchController.value.removeListener(_filterProducts);
    searchController.value.dispose();
    super.onClose();
  }

  void productApi() async {
    EasyLoading.show();
    try {
      var companyResponse =
      await _authRepository.getProducts(companyId:  0, modelId:  0, catId: catId.value,isOld: 0);

      EasyLoading.dismiss();
      if (companyResponse.status == true) {
        allProductList.value = companyResponse.product ?? [];
        filteredProductsList.value = allProductList.value;
      } else {
        snackBarError(Get.context!, companyResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }

  void _filterProducts() {
    final query = searchController.value.text.toLowerCase();
    filteredProductsList.value = allProductList.value.where((product) {
      final shopName = product.productName?.toLowerCase() ?? "";
      return shopName.contains(query);
    }).toList();
  }


}