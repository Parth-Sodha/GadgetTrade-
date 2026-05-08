import 'package:gadge_trade_plus/pages/top_services_all/top_services_controller.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/repository/auth_repository_imp.dart';
import 'package:get/get.dart';

class TopServicesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl());
    Get.put<TopServicesController>(TopServicesController());
  }
}
