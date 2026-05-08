import 'package:gadge_trade_plus/pages/brand_all/brand_all_controller.dart';
import 'package:gadge_trade_plus/repository/auth_repository_imp.dart';
import 'package:get/get.dart';

class BrandAllBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> AuthRepositoryImpl());
    Get.put<BrandAllController>(BrandAllController());
  }
}