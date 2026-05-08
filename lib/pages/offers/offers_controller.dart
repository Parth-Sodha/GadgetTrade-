import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/pages/offers/model/offers_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/logger_util.dart';
import 'package:get/get.dart';

class OffersController extends GetxController {
  final _authRepository = Get.find<AuthRepository>();
  final offersList = <Offer>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    offersApi();
  }

  void offersApi() async {
    EasyLoading.show();
    try {
      var offersResponse = await _authRepository.getOffers();

      EasyLoading.dismiss();
      if (offersResponse.status == true) {
        offersList.value = offersResponse.offers ?? [];
      } else {
        snackBarError(Get.context!, offersResponse.message ?? "");
      }
    } catch (error) {
      EasyLoading.dismiss();
      logger.e("error>>>>>> $error");
    }
  }
}
