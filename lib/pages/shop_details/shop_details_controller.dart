import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/pages/shop_details/model/shop_details_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

import '../../utils/logger_util.dart';

class ShopDetailsController extends GetxController {
  final currentPage = 0.obs;
  final shopDetails = Shopdetail().obs;
  final userId = 0.obs;
  final attachmentsList = <AccessoriesCategory>[].obs;

  final _authRepository = Get.find<AuthRepository>();

  void changePage(int index) {
    currentPage.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    userId.value = Get.arguments ?? 0;
    shopDetailsApi();
  }

  void shopDetailsApi() async {
    EasyLoading.show();
    try {
      var shopResponse = await _authRepository.getShopDetails(userId: userId.value);

      EasyLoading.dismiss();
      if (shopResponse.status == true) {
        shopDetails.value = shopResponse.shopdetail ?? Shopdetail();
        attachmentsList.value = shopResponse.shopdetail?.attachments ?? [];
      } else {
        snackBarError(Get.context!, shopResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }
}
