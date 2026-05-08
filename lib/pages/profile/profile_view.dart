import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/common_indicator_dialog.dart';
import 'package:gadge_trade_plus/common/common_profile_item.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/custom_text_field.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/profile/profile_controller.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileView extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        backgroundColor: colorWhite,
        centerTitle: true,
        isLeading: true,
        title: Text(translation(context).lbl_profile, style: FontConstant.helveticaMedium.copyWith(fontSize: font_16.sp)),
        actions: [
          GestureDetector(
            onTap: () {
              controller.isEdit.value ? controller.isEdit.value = false : controller.isEdit.value = true;
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              padding: EdgeInsets.all(5.sp),
              decoration: const BoxDecoration(shape: BoxShape.circle, color: primaryColor),
              child: SvgPicture.asset(icEdit),
            ),
          ),
        ],
      ),
      body: Obx(() => SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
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
                              ? /*Image.asset(icUser, fit: BoxFit.fill, color: hintTextColor).paddingAll(size_12.r)*/CachedNetworkImage(
                            fit: BoxFit.fill,
                            imageUrl: "${ApiConstant.imageBaseUrl}""${controller.loginData.value.userProfile ?? " "}",
                            placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                            errorWidget: (context, url, error) => const ImageErrorWidget(),
                          )
                              : Image.file(
                                  controller.fileImage.value,
                                  fit: BoxFit.cover,
                                )),
                      Positioned(
                          bottom: 1.h,
                          right: -5,
                          child: controller.isEdit.value
                              ? ClickableWidget(
                                  onTap: () {
                                    showPictureOptionsDialog(context);
                                  },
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
                                  ),
                                )
                              : Container()),
                    ],
                  ),
                )),
                CustomTextField(
                  topMargin: 15.h,
                  enabled: controller.isEdit.value ? true : false,
                  controller: controller.nameController.value,
                  title: translation(context).lbl_name,
                  hintText: translation(context).lbl_name,
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                ),
                CustomTextField(
                    topMargin: 15.h,
                    maxLength: 10,
                    enabled: false,
                    controller: controller.phoneController.value,
                    title: translation(context).lbl_mobile_number,
                    hintText: translation(context).lbl_mobile_number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    keyboardType: TextInputType.text,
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
                  enabled: controller.isEdit.value ? true : false,
                  topMargin: 15.h,
                  controller: controller.emailController.value,
                  title: translation(context).lbl_email,
                  hintText: translation(context).lbl_email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                ),
                Text(translation(context).lbl_address, style: FontConstant.helveticaMedium.copyWith(color: colorBlack)).paddingOnly(top: size_10.h),
                TextFormField(
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.done,
                  controller: controller.addressController.value,
                  maxLines: 4,
                  style:  FontConstant.helveticaRegular.copyWith(color: colorBlack),
                  enabled: controller.isEdit.value ? true : false,
                  decoration: InputDecoration(
                    hintText: translation(context).lbl_address,
                    counterText: '',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                    focusedBorder:
                        OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                    errorBorder:
                        OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                    focusedErrorBorder:
                        OutlineInputBorder(borderRadius: BorderRadius.circular(15.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                    enabledBorder:
                        OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: colorDFE6E9)),
                    disabledBorder:
                        OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: colorDFE6E9)),
                    fillColor: primaryColor,
                  ),
                ).paddingOnly(top: size_3.h),
                controller.isEdit.value ? CustomButton(topMargin: 15.h, text: translation(context).lbl_submit, onTap: () {}) : Container(),
                /*      SizedBox(height: size_10.h),
                ProfileItems(
                  title: translation(context).lbl_phone_number,
                  subTitle: controller.loginData.value.userMobile ?? "",
                  icon: icPhone,
                ).paddingSymmetric(horizontal: size_10.w),
                const Divider(color: colorE4E4E4),
                ProfileItems(
                  title: translation(context).lbl_address,
                  subTitle: controller.loginData.value.address ?? "",
                  icon: icLocation,
                ).paddingSymmetric(horizontal: size_10.w),
                const Divider(color: colorE4E4E4),*/
              ],
            ).paddingSymmetric(horizontal: size_15.w),
          )),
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
