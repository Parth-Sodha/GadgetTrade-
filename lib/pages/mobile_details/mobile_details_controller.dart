import 'package:gadge_trade_plus/common_model/products_reponse.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:get/get.dart';

class MobileDetailsController extends GetxController {
  final productDetails = ProductData().obs;
  final isFromShopDetails = false.obs;

  @override
  void onInit() {
    super.onInit();
    productDetails.value = Get.arguments["productDetails"] ?? ProductData();
    isFromShopDetails.value = Get.arguments["isFromShopDetails"] ?? false;
  }
}
