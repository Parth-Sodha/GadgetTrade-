import 'package:gadge_trade_plus/pages/otp/otp_controller.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:gadge_trade_plus/repository/auth_repository_imp.dart';
import 'package:get/get.dart';

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(()=> AuthRepositoryImpl());
    Get.put<OtpController>(OtpController());
  }
}