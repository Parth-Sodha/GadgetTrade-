import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/common/apply_coupon_tile.dart';
import 'package:gadge_trade_plus/common/common_indicator_dialog.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/offers/offers_controller.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class OffersView extends GetView<OffersController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(translation(context).lbl_offers, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
      ),
      body: Obx(() => ListView.builder(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: controller.offersList.value.length,
            itemBuilder: (BuildContext context, int index) {
              return ApplyCouponTile(
                clipBehavior: Clip.antiAlias,
                childrenPadding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_5.h),
                expandedAlignment: Alignment.centerLeft,
                icon: Container(
                  height: size_50.h,
                  width: size_50.h,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(
                    color: colorWhite,
                    shape: BoxShape.circle,
                  ),
                  child: CachedNetworkImage(
                    fit: BoxFit.fill,
                    imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.offersList.value[index].shopLogo ?? " "}",
                    placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                    errorWidget: (context, url, error) => const ImageErrorWidget(),
                  ),
                ).paddingOnly(left: size_5.w),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(controller.offersList.value[index].name ?? "",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack)),
                    Text(getValidTillText(controller.offersList.value[index].endDate ?? ""),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack))
                        .paddingOnly(top: size_5.h)
                  ],
                ),
                children: <Widget>[
                  Text(controller.offersList.value[index].description ?? "",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack))
                ],
              ).paddingSymmetric(horizontal: size_10.w, vertical: size_5.h);
            },
          )),
    );
  }
}
