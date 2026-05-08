import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/custom_text_field.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/login/login_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

import '../../constant/app_colors.dart';

class LoginView extends GetView<LoginController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                translation(context).lbl_login,
                style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_20.sp),
              ),
              CustomTextField(
                  topMargin: 15.h,
                  controller: controller.phoneController.value,
                  title: translation(context).lbl_mobile_number,
                  hintText: translation(context).lbl_mobile_number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  maxLength: 10,
                  prefix: GestureDetector(
                    onTap: () {},
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(width: 10.w),
                        const Text('+91', style: FontConstant.helveticaRegular),
                        SizedBox(width: 5.w),
                        VerticalDivider(color: hintTextColor, endIndent: 10.h, indent: 10.h, thickness: 0.8.w),
                        SizedBox(width: 5.w),
                      ],
                    ),
                  )),
              CustomTextField(
                topMargin: size_10.h,
                controller: controller.passwordController.value,
                title: translation(context).lbl_password,
                hintText: translation(context).lbl_password,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
              ),
              CustomButton(
                  topMargin: 15.h,
                  text: translation(context).lbl_login,
                  onTap: () {
                    controller.loginValid();
                    // Get.toNamed(Routes.otp);
                  }),
              ClickableWidget(
                onTap: () {
                  Get.toNamed(Routes.signup);
                },
                child: Center(
                  child: RichText(
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      text:
                          TextSpan(text:translation(context).lbl_don_have_account, style: FontConstant.helveticaMedium.copyWith(color: hintTextColor), children:  [
                        TextSpan(
                          text: translation(context).lbl_signup,
                          style: FontConstant.helveticaRegular,
                        ),
                      ])).paddingOnly(top: size_10.sp),
                ),
              ),
            ],
          ).paddingSymmetric(horizontal: size_15.w),
        ),
      ),
    );
  }
}
