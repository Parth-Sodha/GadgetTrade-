import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/pin.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/otp/otp_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:get/get.dart';

class OtpView extends GetView<OtpController> {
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
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                  padding: EdgeInsets.only(top: 30.h, bottom: 3.h),
                  child: Text('Phone Verification', style: FontConstant.helveticaBold.copyWith(fontSize: font_20.sp))),
              Padding(
                  padding: EdgeInsets.only(bottom: 3.h),
                  child: Text('Please enter code sent to number', style: FontConstant.helveticaMedium.copyWith(color: hintTextColor))),
              Text('+91 9999999999', style: FontConstant.helveticaRegular.copyWith(fontSize: font_16.sp)),
              pinCodeField(context).paddingOnly(top: size_30.h,left: size_20.h,right: size_20.h),
              CustomButton(
                  topMargin: size_10.h,
                  text: 'Verify Code',
                  onTap: () {
                    Get.toNamed(Routes.homePage);
                  }),
              Center(
                child: RichText(
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(text: '${"Having a problem"} ', style: FontConstant.helveticaMedium.copyWith(color: hintTextColor), children: const [
                      TextSpan(
                        text: 'Resend code',
                        style: FontConstant.helveticaRegular,
                      ),
                    ])).paddingOnly(top: size_10.h),
              ),
            ],
          ).paddingSymmetric(horizontal: size_10.w),
        ),
      ),
    );
  }

  Widget pinCodeField(context) {
    return PinCodeTextField(
      showCursor: false,
      keyboardType: TextInputType.number,
      appContext: context,
      length: 4,
      onChanged: (value) {},
      controller: controller.otpController.value,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      textStyle: FontConstant.helveticaRegular,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.circle,
        inactiveFillColor: hintTextColor,
        selectedFillColor: Colors.black,
        borderWidth: 1.w,
        borderRadius: BorderRadius.circular(15.sp),
        selectedColor: primaryColor,
        inactiveColor: hintTextColor,
        activeColor: primaryColor,
      ),
      onCompleted: (value) {
        controller.otpController.value.text = value;
      },
    );
  }
}
