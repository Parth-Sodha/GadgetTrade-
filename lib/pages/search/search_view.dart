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
import 'package:gadge_trade_plus/pages/search/search_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class SearchView extends GetView<SearchViewController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        backgroundColor: colorWhite,
        isLeading: true,
        centerTitle: true,
        title: Text(translation(context).lbl_search, style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_16.sp)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                hintText: translation(context).lbl_search,
                suffixIconMinWidth: 40.w,
                suffixIconMaxWidth: 48.w,
                borderColor: Colors.transparent,
                fillColor: colorF1F5F6,
                filled: true,
                suffixIcon: CustomButton(
                  borderRadius: 12.r,
                  height: 32.h,
                  rightMargin: 5.w,
                  leftMargin: 5.w,
                  topMargin: 3.h,
                  bottomMargin: 3.h,
                  childWidget: SvgPicture.asset(icSearch),
                  onTap: () {},
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 15.h),
                height: 30.h,
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.filters.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        controller.selectedFilter.value = index;
                        FocusScope.of(context).unfocus();
                      },
                      child: Obx(() => Container(
                            height: 35.h,
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            alignment: Alignment.center,
                            margin: EdgeInsets.only(right: 8.w, left: 0),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(size_100.r),
                                border: Border.all(color: controller.selectedFilter.value == index ? primaryColor : hintTextColor),
                                color: colorWhite),
                            child: Text(
                              controller.filters[index],
                              style: FontConstant.helveticaMedium.copyWith(fontSize: font_12.sp,color: controller.selectedFilter.value == index ? primaryColor : hintTextColor),
                            ),
                          )),
                    );
                  },
                ),
              ),

              if(controller.selectedFilter.value == 0)
                ListView.builder(
                    itemCount: 5,
                    shrinkWrap: true,
                    physics: ScrollPhysics(),
                    itemBuilder: (context, index) {

                      return ClickableWidget(
                        onTap: () {
                          // Get.toNamed(Routes.mobileDetails, arguments: {"productDetails":controller.filteredProductsList[index],"isFromShopDetails":false});
                        },
                        child: Container(
                          height: size_90.h,
                          decoration: BoxDecoration(
                            boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                            color: colorWhite,
                            borderRadius: BorderRadius.circular(size_10.r),
                          ),
                          child: Row(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min,children: [
                            Flexible(
                              flex: 25,
                              child: Center(
                                child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.only(topLeft: Radius.circular(size_10.r), bottomLeft: Radius.circular(size_10.r)),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: CachedNetworkImage(
                                      fit: BoxFit.fill,
                                      height: Get.width,
                                      imageUrl: "${ApiConstant.imageBaseUrl}" "${"products.attachments?[0].image" ?? " "}",
                                      placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                      errorWidget: (context, url, error) => const ImageErrorWidget(),
                                    )),
                              ),
                            ),
                            Flexible(
                              flex: 75,
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: size_5.h),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                      child: Text(
                                        "productName" ?? "",
                                        style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                      child: Row(
                                        children: [
                                          Text(translation(context).lbl_rupee + "mopPrice" ?? "",
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: FontConstant.helveticaBold.copyWith(color: primaryColor, fontSize: font_12.sp)),
                                          "discount" == "0"
                                              ? Container()
                                              : Padding(
                                            padding: EdgeInsets.symmetric(horizontal: size_5.w),
                                            child: Text(translation(context).lbl_rupee + "landingPrice",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: FontConstant.helveticaRegular.copyWith(
                                                    color: color888B8B, fontSize: font_11.sp, decoration: TextDecoration.lineThrough)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    "discount" == "0"
                                        ? Container()
                                        : Text("discount" + translation(context).lbl_off,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaMedium.copyWith(color: Colors.green, fontSize: font_10.sp))
                                        .paddingSymmetric(horizontal: size_10.w),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        left: size_10.w,
                                        right: size_10.w,
                                        top: size_5.h,
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                              height: size_25.h,
                                              width: size_28.w,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(Radius.circular(size_100.r)),
                                              ),
                                              clipBehavior: Clip.antiAlias,
                                              child: CachedNetworkImage(
                                                fit: BoxFit.fill,
                                                imageUrl: "${ApiConstant.imageBaseUrl}" "${"products.shopLogo" ?? ""}",
                                                placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                                errorWidget: (context, url, error) => const ImageErrorWidget(),
                                              )),
                                          Text(
                                            "shopName" ?? "",
                                            style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_11.sp),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ).paddingSymmetric(horizontal: size_5.w),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ]),
                        ).paddingSymmetric(vertical: size_5.h),
                      );
                    }).paddingOnly(top: size_10.h)
              else if(controller.selectedFilter.value == 1)
                ListView.builder(
                    itemCount: 5,
                    shrinkWrap: true,
                    physics: ScrollPhysics(),
                    itemBuilder: (context, index) {
                      return ClickableWidget(
                        onTap: () {
                          // Get.toNamed(Routes.mobileDetails, arguments: {"productDetails":controller.filteredProductsList[index],"isFromShopDetails":false});
                        },
                        child: Container(
                          height: size_90.h,
                          decoration: BoxDecoration(
                            boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                            color: colorWhite,
                            borderRadius: BorderRadius.circular(size_10.r),
                          ),
                          child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                            Flexible(
                              flex: 25,
                              child: Center(
                                child: "products.attachments?.length" != 0
                                    ? Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(size_10.r), bottomLeft: Radius.circular(size_10.r)),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: CachedNetworkImage(
                                      fit: BoxFit.fill,
                                      height: Get.width,
                                      imageUrl: "${ApiConstant.imageBaseUrl}" "${"products.attachments?[0].image" ?? " "}",
                                      placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                      errorWidget: (context, url, error) => const ImageErrorWidget(),
                                    ))
                                    : Container(),
                              ),
                            ),
                            Flexible(
                              flex: 75,
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: size_5.h),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                      child: Text(
                                        "products.productName" ?? "",
                                        style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                      child: Row(
                                        children: [
                                          Text(translation(context).lbl_rupee + "mopPrice" ?? "",
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: FontConstant.helveticaBold.copyWith(color: primaryColor, fontSize: font_12.sp)),
                                          "products.discount" == "0"
                                              ? Container()
                                              : Padding(
                                            padding: EdgeInsets.symmetric(horizontal: size_5.w),
                                            child: Text(translation(context).lbl_rupee + "landingPrice",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: FontConstant.helveticaRegular.copyWith(
                                                    color: color888B8B,
                                                    fontSize: font_11.sp,
                                                    decoration: TextDecoration.lineThrough)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    "products.discount" == "0"
                                        ? Container()
                                        : Text("discount" + translation(context).lbl_off,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaMedium.copyWith(color: Colors.green, fontSize: font_10.sp))
                                        .paddingSymmetric(horizontal: size_10.w),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        left: size_10.w,
                                        right: size_10.w,
                                        top: size_5.h,
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                              height: size_25.h,
                                              width: size_28.w,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(Radius.circular(size_100.r)),
                                              ),
                                              clipBehavior: Clip.antiAlias,
                                              child: CachedNetworkImage(
                                                fit: BoxFit.fill,
                                                imageUrl: "${ApiConstant.imageBaseUrl}" "${"products.shopLogo" ?? ""}",
                                                placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                                errorWidget: (context, url, error) => const ImageErrorWidget(),
                                              )),
                                          Text(
                                            "products.shopName" ?? "",
                                            style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_11.sp),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ).paddingSymmetric(horizontal: size_5.w),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ]),
                        ).paddingSymmetric(vertical: size_5.h),
                      );
                    }).paddingOnly(top: size_10.h)
              else if(controller.selectedFilter.value == 2)
                  ListView.builder(
                      itemCount: 5,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return ClickableWidget(
                          onTap: () {
                            // Get.toNamed(Routes.shopDetails,arguments: vendor.userId);
                          },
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
                                      imageUrl: "${ApiConstant.imageBaseUrl}" "${"vendor.logo" ?? " "}",
                                      placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                      errorWidget: (context, url, error) => const ImageErrorWidget(),
                                    )),
                                SizedBox(width: size_10.w),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("shopName" ?? "",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp)),
                                      Text("address" ?? "",
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: FontConstant.helveticaMedium.copyWith(color: colorA9ABB5, fontSize: font_11.sp)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ).paddingSymmetric(vertical: size_5.h),
                        );
                      }).paddingOnly(top: size_10.h)

              /*if (controller.filters[controller.selectedFilter.value] == 'All')
                Padding(
                  padding: EdgeInsets.only(top: 15.h),
                  child: Text('most searched'.tr, style: FontConstant.helveticaMedium.copyWith(color: hintTextColor, fontSize: size_13.sp)),
                ),
              if (controller.filters[controller.selectedFilter.value] == 'All')
                ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(vertical: size_10.h),
                    itemCount: 5,
                    physics: const BouncingScrollPhysics(),
                    separatorBuilder: (context, index) {
                      return const Divider(height: 0, color: colorD9D9D9);
                    },
                    itemBuilder: (context, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: SvgPicture.asset(arrowCrossUp),
                        title: Text('Rajkot', style: FontConstant.helveticaRegular.copyWith(color: colorBlack,fontSize: font_14.sp)),
                      );
                    })
              else if (controller.filters[controller.selectedFilter.value] == 'Services')
                GridView.builder(
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 1.w,  childAspectRatio: 0.62.h),
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
                        child: Container(
                          decoration: BoxDecoration(
                            boxShadow:  [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                            color: colorWhite,
                            borderRadius: BorderRadius.circular(size_10.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  height: size_100.h,
                                  width: Get.width,
                                  margin: EdgeInsets.only(bottom: size_12.h),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(size_10.r)),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: Image.asset(imgShop, fit: BoxFit.fill)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Service Name",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack)),
                                  Text("Service Description",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: FontConstant.helveticaMedium.copyWith(color: colorA9ABB5, fontSize: font_10.sp)),
                                ],
                              ).paddingOnly(left: size_5.w, right: size_5.w, bottom: size_5.h),
                            ],
                          ),
                        ),
                      );
                    }),*/
            ],
          ),
        ),
      ),
    );
  }
}
