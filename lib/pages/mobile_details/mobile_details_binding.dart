import 'package:gadge_trade_plus/pages/mobile_details/mobile_details_controller.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/repository/auth_repository_imp.dart';
import 'package:get/get.dart';

class MobileDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl());
    Get.put<MobileDetailsController>(MobileDetailsController());
  }
}
