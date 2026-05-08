import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/notification/notification_controller.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class NotificationView extends GetView<NotificationController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        backgroundColor: colorWhite,
        isLeading: true,
        centerTitle: true,
        title: Text(translation(context).lbl_notification, style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_16.sp)),
      ),
      body: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          itemCount: 10,
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(horizontal: size_15.w, vertical: size_10.h),
          itemBuilder: (BuildContext context, index) {
            return Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: size_15.w, vertical: size_10.h),
              margin: EdgeInsets.only(bottom: size_12.h),
              decoration: BoxDecoration(
                color: colorWhite,
                border: Border.all(color: colorEDEEF4),
                borderRadius: BorderRadius.circular(size_10.r),
              ),
              child: Row(
                children: [
                  Container(
                    height: size_45.h,
                    width: size_45.h,
                    margin: EdgeInsets.only(right: size_12.h),
                    decoration: const BoxDecoration(color: Color(0xFFDBEAFE), shape: BoxShape.circle),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'This is Test Notification',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FontConstant.helveticaMedium.copyWith(fontSize: font_13.sp),
                              ),
                            ),
                            SizedBox(width: size_10.w),
                            Text(
                              "09:29 AM",
                              style: FontConstant.helveticaRegular.copyWith(fontSize: font_11.sp, color: color888B8B),
                            ),
                          ],
                        ),
                        Text(
                          'This is Test Notification from developer side so ignore it.',
                          style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
