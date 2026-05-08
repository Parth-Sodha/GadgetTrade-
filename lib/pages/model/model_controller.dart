import 'package:flutter/cupertino.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';
import 'package:get/get.dart';

class ModelAllController extends GetxController {
  final searchController = TextEditingController().obs;
  final companyList = CompanyList().obs;
  final filteredCompanyModelList = <Companymodel>[].obs;


  @override
  void onInit() {
    super.onInit();

    companyList.value = Get.arguments ?? CompanyList();
    filteredCompanyModelList.value = companyList.value.companymodel??[];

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
    filteredCompanyModelList.value = companyList.value.companymodel!.where((vendor) {
      final shopName = vendor.modelName?.toLowerCase() ?? "";
      return shopName.contains(query);
    }).toList();
  }

}
