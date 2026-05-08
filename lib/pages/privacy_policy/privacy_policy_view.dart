import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/privacy_policy/privacy_policy_controller.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class PrivacyPolicyView extends GetView<PrivacyPolicyController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(translation(context).lbl_privacy_policy, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
      ),
    );
  }
}
