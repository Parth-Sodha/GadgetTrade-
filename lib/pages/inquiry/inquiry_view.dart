import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/custom_text_field.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/inquiry/inquiry_controller.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class InquiryView extends GetView<InquiryController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(translation(context).lbl_inquiry, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              topMargin: size_10.h,
              controller: controller.titleController.value,
              title: translation(context).lbl_inquiry_title,
              hintText: translation(context).lbl_inquiry_title,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.next,
            ),
            Text(translation(context).lbl_inquiry_description, style: FontConstant.helveticaMedium.copyWith(color: colorBlack))
                .paddingOnly(top: size_10.h),
            TextFormField(
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,
              controller: controller.descriptionController.value,
              maxLines: 4,
              style: FontConstant.helveticaRegular.copyWith(color: colorBlack),
              decoration: InputDecoration(
                hintText: translation(context).lbl_inquiry_description,
                counterText: '',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                focusedErrorBorder:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15.r), borderSide: BorderSide(width: 1.w, color: primaryColor)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: colorDFE6E9)),
                disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(width: 1.w, color: colorDFE6E9)),
                fillColor: primaryColor,
              ),
            ).paddingOnly(top: size_3.h),
            CustomButton(topMargin: 15.h, text: translation(context).lbl_submit, onTap: () {}),
          ],
        ).paddingSymmetric(horizontal: size_15.w),
      ),
    );
  }
}
