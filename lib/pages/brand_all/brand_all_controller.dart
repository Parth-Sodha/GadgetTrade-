import 'package:flutter/cupertino.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';
import 'package:get/get.dart';

class BrandAllController extends GetxController {
  final searchController = TextEditingController().obs;
  final companyList = <CompanyList>[].obs;
  final filteredBrandList = <CompanyList>[].obs;

  @override
  void onInit() {
    super.onInit();

    companyList.value = Get.arguments ?? [];
    filteredBrandList.value = companyList.value;

    searchController.value.addListener(_filterBrands);
  }

  @override
  void onClose() {
    searchController.value.removeListener(_filterBrands);
    searchController.value.dispose();
    super.onClose();
  }

  void _filterBrands() {
    final query = searchController.value.text.toLowerCase();
    filteredBrandList.value = companyList.value.where((vendor) {
      final shopName = vendor.companyName?.toLowerCase() ?? "";
      return shopName.contains(query);
    }).toList();
  }
}
