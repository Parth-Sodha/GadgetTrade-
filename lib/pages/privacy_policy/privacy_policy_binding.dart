import 'package:gadge_trade_plus/pages/privacy_policy/privacy_policy_controller.dart';
import 'package:get/get.dart';

class PrivacyPolicyBinding extends Bindings{
  @override
  void dependencies() {
    Get.put<PrivacyPolicyController>(PrivacyPolicyController());
  }
}