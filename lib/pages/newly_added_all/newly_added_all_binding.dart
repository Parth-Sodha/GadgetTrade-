import 'package:gadge_trade_plus/pages/newly_added_all/newly_added_all_controller.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/repository/auth_repository_imp.dart';
import 'package:get/get.dart';

class NewlyAddedAllBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(()=> AuthRepositoryImpl());
    Get.put<NewlyAddedAllController>(NewlyAddedAllController());
  }

}