import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/common_indicator_dialog.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/custom_text_field.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/main.dart';
import 'package:gadge_trade_plus/pages/top_vendor_all/top_vendor_all_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class TopVendorAllView extends GetView<TopVendorAllController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(translation(context).lbl_top_vendors, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
      ),
      body: Obx(() => Column(
            children: [
              CustomTextField(
                controller: controller.searchController.value,
                hintText: translation(context).lbl_search,
                suffixIconMinWidth: size_40.w,
                suffixIconMaxWidth: size_48.w,
                borderColor: Colors.transparent,
                fillColor: colorF1F5F6,
                filled: true,
                textInputAction: TextInputAction.done,
                onChanged: (value) {},
                suffixIcon: CustomButton(
                  borderRadius: size_8.r,
                  height: size_32.h,
                  rightMargin: size_5.w,
                  leftMargin: size_5.w,
                  topMargin: size_3.h,
                  bottomMargin: size_3.h,
                  childWidget: SvgPicture.asset(icSearch),
                  onTap: () {
                    removeFocus();
                  },
                ),
              ).paddingOnly(left: size_10.w, right: size_10.w, bottom: size_5.h),
              Expanded(
                child: ListView.builder(
                    itemCount: controller.filteredVendorsList.value.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final vendor = controller.filteredVendorsList.value[index];

                      return ClickableWidget(
                        onTap: () {
                          Get.toNamed(Routes.shopDetails,arguments: vendor.userId);
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_5.h),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
                            decoration: BoxDecoration(
                              boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                              color: colorWhite,
                              borderRadius: BorderRadius.circular(size_10.r),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                    borderRadius: BorderRadius.circular(size_12.r),
                                    child: CachedNetworkImage(
                                      fit: BoxFit.fill,
                                      height: size_50.h,
                                      width: size_50.h,
                                      imageUrl: "${ApiConstant.imageBaseUrl}" "${vendor.logo ?? " "}",
                                      placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                      errorWidget: (context, url, error) => const ImageErrorWidget(),
                                    )),
                                SizedBox(width: size_10.w),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(vendor.shopName ?? "",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp)),
                                      Text(vendor.address ?? "",
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: FontConstant.helveticaMedium.copyWith(color: colorA9ABB5, fontSize: font_11.sp)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ],
          )),
    );
  }
}
