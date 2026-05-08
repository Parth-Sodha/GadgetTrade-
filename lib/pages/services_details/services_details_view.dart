import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/image_slider.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/mobile_details/mobile_details_view.dart';
import 'package:gadge_trade_plus/pages/services_details/services_details_controller.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class ServicesDetailsView extends GetView<ServicesDetailsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(translation(context).lbl_services_details, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
      ),
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.only(
              top: size_20.h,
            ),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(size_20.r),
            ),
            child: ImageSlideshow(
                height: (Get.width) / 2,
                indicatorColor: Colors.grey,
                indicatorBackgroundColor: Colors.white,
                autoPlayInterval: 4000,
                isLoop: true,
                children: List.generate(
                    controller.images.length,
                        (index) => ClickableWidget(
                      onTap: () {
                        Get.to(() => FullScreenImageView(
                          images: controller.images,
                          initialIndex: index,
                        ));
                      },
                      child: Image.asset(
                        controller.images[index],
                        fit: BoxFit.fill,
                      ),
                    ))),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(translation(context).lbl_services_type, style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
              Expanded(child: Text("--", style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
            ],
          ).paddingOnly(top: size_10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(translation(context).lbl_certified_services, style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
              Expanded(child: Text("--", style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
            ],
          ).paddingOnly(top: size_10.h),
          Row(
            children: [
              Text(translation(context).lbl_price,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FontConstant.helveticaRegular.copyWith(color: color888B8B, fontSize: font_12.sp)),
              Text("Price",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FontConstant.helveticaRegular.copyWith(color: color888B8B, fontSize: font_12.sp, decoration: TextDecoration.lineThrough))
                  .paddingSymmetric(horizontal: size_5.w),
              Text("44% off",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FontConstant.helveticaRegular.copyWith(color: color888B8B, fontSize: font_12.sp)),
            ],
          ).paddingOnly(top: size_10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(translation(context).lbl_services_description, style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
              Expanded(child: Text("--", style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
            ],
          ).paddingOnly(top: size_10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(translation(context).lbl_shop_name, style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
              Expanded(child: Text("--", style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
            ],
          ).paddingOnly(top: size_10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(translation(context).lbl_shop_address, style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
              Expanded(child: Text("--", style: FontConstant.helveticaRegular.copyWith(color: color888B8B)).paddingOnly(top: size_10.h)),
            ],
          ).paddingOnly(top: size_10.h),
        ],
      ).paddingSymmetric(horizontal: size_10.w),
    );
  }
}
