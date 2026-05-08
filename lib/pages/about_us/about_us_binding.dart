import 'package:gadge_trade_plus/pages/about_us/about_us_controller.dart';
import 'package:get/get.dart';

class AboutUsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AboutUsController>(AboutUsController());
  }
}
