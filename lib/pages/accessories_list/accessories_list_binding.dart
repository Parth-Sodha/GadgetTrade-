import 'package:gadge_trade_plus/pages/accessories_list/accessories_list_controller.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/repository/auth_repository_imp.dart';
import 'package:get/get.dart';

class AccessoriesListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl());
    Get.put<AccessoriesListController>(AccessoriesListController());
  }
}
