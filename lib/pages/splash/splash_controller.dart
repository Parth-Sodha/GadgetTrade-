import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/storage_utils.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final isLogin = false.obs;

  @override
  void onInit() async {
    super.onInit();
    isLogin.value = await StorageUtil.getData(StorageUtil.cKeyIsLogin) ?? false;
    print("isLogin==> ${isLogin.value}");
    Future.delayed(const Duration(seconds: 1), () {
      if (isLogin.value) {
        Get.toNamed(Routes.homePage);
      } else {
        Get.toNamed(Routes.login);
      }
    });
  }
}
