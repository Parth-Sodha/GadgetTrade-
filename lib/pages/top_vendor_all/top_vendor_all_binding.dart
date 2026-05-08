import 'package:gadge_trade_plus/pages/top_vendor_all/top_vendor_all_controller.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/repository/auth_repository_imp.dart';
import 'package:get/get.dart';

class TopVendorAllBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl());
    Get.put<TopVendorAllController>(TopVendorAllController());
  }
}
