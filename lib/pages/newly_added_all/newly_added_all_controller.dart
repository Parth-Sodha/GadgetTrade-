import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/common_model/products_reponse.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:get/get.dart';

class NewlyAddedAllController extends GetxController {
  final searchController = TextEditingController().obs;
  final _authRepository = Get.find<AuthRepository>();
  final allProductList = <ProductData>[].obs;
  final companyList = Companymodel().obs;
  final filteredProductsList = <ProductData>[].obs;
  final isFrom = "".obs;

  @override
  void onInit() {
    super.onInit();
    companyList.value = Get.arguments['CompanyData'] ?? Companymodel();
    isFrom.value = Get.arguments['isFrom'] ?? "";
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
    print("catId==> ${companyList.value.companyId} modelId==> ${companyList.value.id}");
    EasyLoading.show();
    try {
      var companyResponse = await _authRepository.getProducts(
          companyId: companyList.value.companyId ?? 0,
          modelId: companyList.value.id ?? 0,
          catId: 0,
          isOld: isFrom.value == "oldMobile"
              ? 1
              : isFrom.value == "NewlyAddedViewAll"
                  ? 2
                  : 0);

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
