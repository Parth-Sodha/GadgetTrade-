import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/pages/top_services_all/model/top_service_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:get/get.dart';

class ServicesController extends GetxController {
  final searchController = TextEditingController().obs;
  final _authRepository = Get.find<AuthRepository>();
  final allServicesList = <AllServiceList>[].obs;
  final filteredServicesList = <AllServiceList>[].obs;

  @override
  void onInit() {
    super.onInit();
    getServicesApi();
    searchController.value.addListener(_filterServices);
  }

  @override
  void onClose() {
    searchController.value.removeListener(_filterServices);
    searchController.value.dispose();
    super.onClose();
  }

  void getServicesApi() async {
    EasyLoading.show();
    try {
      var servicesResponse = await _authRepository.getServices();

      EasyLoading.dismiss();
      if (servicesResponse.status == true) {
        allServicesList.value = servicesResponse.services ?? [];
        filteredServicesList.value = allServicesList.value;
      } else {
        snackBarError(Get.context!, servicesResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }

  void _filterServices() {
    final query = searchController.value.text.toLowerCase();
    filteredServicesList.value = allServicesList.value.where((vendor) {
      final shopName = vendor.name?.toLowerCase() ?? "";
      return shopName.contains(query);
    }).toList();
  }
}
