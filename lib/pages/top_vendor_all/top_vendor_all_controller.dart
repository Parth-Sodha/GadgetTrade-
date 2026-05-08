import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/pages/top_vendor_all/model/top_vendor_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:get/get.dart';

class TopVendorAllController extends GetxController {
  final searchController = TextEditingController().obs;
  final _authRepository = Get.find<AuthRepository>();
  final allVendorsList = <AllVendor>[].obs;
  final filteredVendorsList = <AllVendor>[].obs;



  @override
  void onInit() {
    super.onInit();
    getVendorsApi();
    searchController.value.addListener(_filterVendors);
  }


  @override
  void onClose() {
    searchController.value.removeListener(_filterVendors);
    searchController.value.dispose();
    super.onClose();
  }

  void getVendorsApi() async {
    EasyLoading.show();
    try {
      var servicesResponse = await _authRepository.getVendors();

      EasyLoading.dismiss();
      if (servicesResponse.status == true) {
        allVendorsList.value = servicesResponse.vendors ?? [];
        filteredVendorsList.value = allVendorsList.value;

      } else {
        snackBarError(Get.context!, servicesResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }


  void _filterVendors() {
    final query = searchController.value.text.toLowerCase();
    filteredVendorsList.value = allVendorsList.value.where((vendor) {
      final shopName = vendor.shopName?.toLowerCase() ?? "";
      return shopName.contains(query);
    }).toList();
  }
}
