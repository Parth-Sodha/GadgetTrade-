import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/custom_text_field.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/signup/signup_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SignupView extends GetView<SignupController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(
          isLeading: true,
          centerTitle: true,
          backgroundColor: colorWhite,
        ),
        backgroundColor: colorWhite,
        body: Obx(() => SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    translation(context).lbl_signup,
                    style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_20.sp),
                  ),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        showPictureOptionsDialog(context);
                      },
                      child: Container(
                        width: size_55.h,
                        height: size_55.h,
                        decoration: BoxDecoration(color: colorWhite, shape: BoxShape.circle, border: Border.all(color: hintTextColor)),
                        child: Stack(
                          clipBehavior: Clip.none,
                          fit: StackFit.expand,
                          children: [
                            ClipRRect(
                                borderRadius: BorderRadius.circular(size_100.r),
                                child: controller.fileImage.value.path == ""
                                    ? Image.asset(
                                        icUser,
                                        fit: BoxFit.fill,
                                    color: hintTextColor
                                      ).paddingAll(size_12.r)
                                    : Image.file(
                                        controller.fileImage.value,
                                        fit: BoxFit.cover,
                                      )),
                            Positioned(
                                bottom: 1.h,
                                right: -5,
                                child: Container(
                                  padding: EdgeInsets.all(5.sp),
                                  decoration: const BoxDecoration(
                                    color: colorWhite,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(color: colorD9D9D9, blurRadius: 3.0),
                                    ],
                                  ),
                                  child: SvgPicture.asset(icCamera),
                                )),
                          ],
                        ),
                      ),
                    ),
                  ).paddingOnly(top: size_15.h),
                  CustomTextField(
                    topMargin: 15.h,
                    controller: controller.nameController.value,
                    title: translation(context).lbl_name,
                    hintText: translation(context).lbl_name,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                  CustomTextField(
                      topMargin: 15.h,
                      maxLength: 10,
                      controller: controller.phoneController.value,
                      title: translation(context).lbl_mobile_number,
                      hintText: translation(context).lbl_mobile_number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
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
                    topMargin: 15.h,
                    controller: controller.emailController.value,
                    title: translation(context).lbl_email,
                    hintText: translation(context).lbl_email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                  CustomTextField(
                    topMargin: 15.h,
                    controller: controller.passwordController.value,
                    title: translation(context).lbl_password,
                    hintText: translation(context).lbl_password,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                  CustomTextField(
                    topMargin: 15.h,
                    controller: controller.confirmPasswordController.value,
                    title: translation(context).lbl_confirm_password,
                    hintText: translation(context).lbl_confirm_password,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.done,
                  ),
                  CustomButton(
                      topMargin: 15.h,
                      text: translation(context).lbl_sign_up,
                      onTap: () {
                        controller.signupValid();
                      }),
                  ClickableWidget(
                    onTap: () {
                      Get.toNamed(Routes.login);
                    },
                    child: Center(
                      child: RichText(
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          text: TextSpan(
                              text: translation(context).lbl_already_have_account,
                              style: FontConstant.helveticaMedium.copyWith(color: hintTextColor),
                              children: [
                                TextSpan(
                                  text: translation(context).lbl_login,
                                  style: FontConstant.helveticaRegular,
                                ),
                              ])).paddingOnly(top: size_10.sp),
                    ),
                  ),
                ],
              ).paddingSymmetric(horizontal: size_15.w),
            )),
      ),
    );
  }

  void showPictureOptionsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                controller.getImage(context, ImageSource.camera);
              },
              child: Text(translation(context).lbl_take_a_picture,
                  style: FontConstant.helveticaRegular.copyWith(color: colorBlack, fontSize: size_11.sp)),
            ).paddingOnly(top: size_5.sp),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                controller.getImage(context, ImageSource.gallery);
              },
              child: Text(
                translation(context).lbl_take_from_gallery,
                style: FontConstant.helveticaRegular.copyWith(color: colorBlack, fontSize: size_11.sp),
              ),
            ).paddingOnly(bottom: size_5.sp),
          ],
        );
      },
    );
  }
}
