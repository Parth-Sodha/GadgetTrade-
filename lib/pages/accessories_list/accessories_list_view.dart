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
import 'package:gadge_trade_plus/common/widget_no_data_found.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/main.dart';
import 'package:gadge_trade_plus/pages/accessories_list/accessories_list_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class AccessoriesListView extends GetView<AccessoriesListController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(translation(context).lbl_mobile_accessories, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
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
                child: /*GridView.builder(
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 1.w,  childAspectRatio: 0.55.h),
                itemCount: 10,
                shrinkWrap: true,
                physics: const ScrollPhysics(),
                itemBuilder: (context, index) {
                  return ClickableWidget(
                    onTap: () {
                      Get.toNamed(Routes.accessoriesDetails);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow:  [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                          color: colorWhite,
                          borderRadius: BorderRadius.circular(size_10.r),
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Container(
                              height: size_115.h,
                              width: size_150.w,
                              margin: EdgeInsets.only(bottom: size_12.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(size_10.r)),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Image.asset(icAccessories, fit: BoxFit.fill)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: size_10.w),
                            child: Text(
                              translation(context).lbl_accessories_name,
                              style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Row(
                            children: [
                              Text(translation(context).lbl_price,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FontConstant.helveticaRegular.copyWith(color: color888B8B, fontSize: font_12.sp)),
                              Text("Price",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FontConstant.helveticaRegular
                                          .copyWith(color: color888B8B, fontSize: font_12.sp, decoration: TextDecoration.lineThrough))
                                  .paddingSymmetric(horizontal: size_5.w),
                              Text("44% off",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FontConstant.helveticaRegular.copyWith(color: color888B8B, fontSize: font_12.sp)),
                            ],
                          ).paddingSymmetric(horizontal: size_10.w),
                          Padding(
                            padding: EdgeInsets.only(left: size_10.w, right: size_10.w, top: size_5.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                    height: size_25.h,
                                    width: size_25.w,
                                    margin: EdgeInsets.only(bottom: size_12.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(size_100.r)),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Image.asset(imgShop, fit: BoxFit.fill)),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      translation(context).lbl_shop_name,
                                      style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_11.sp),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      "----",
                                      style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_11.sp),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ).paddingSymmetric(horizontal: size_5.w),
                              ],
                            ),
                          ),
                        ]),
                      ),
                    ),
                  );
                })*/
                    controller.filteredProductsList.isNotEmpty
                        ? ListView.builder(
                            shrinkWrap: true,
                            itemCount: controller.filteredProductsList.length,
                            itemBuilder: (context, index) {
                              final products = controller.filteredProductsList.value[index];

                              return ClickableWidget(
                                onTap: () {
                                  Get.toNamed(Routes.mobileDetails, arguments: {"productDetails":controller.filteredProductsList[index],"isFromShopDetails":false});
                                },
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_5.h),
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
                                          child: products.attachments?.length != 0
                                              ? Container(
                                                  // height: size_115.h,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.only(
                                                        topLeft: Radius.circular(size_10.r), bottomLeft: Radius.circular(size_10.r)),
                                                  ),
                                                  clipBehavior: Clip.antiAlias,
                                                  child: CachedNetworkImage(
                                                    fit: BoxFit.fill,
                                                    height: Get.width,
                                                    imageUrl: "${ApiConstant.imageBaseUrl}" "${products.attachments?[0].image ?? " "}",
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
                                                  products.productName ?? "",
                                                  style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                                child: Row(
                                                  children: [
                                                    Text(translation(context).lbl_rupee + products.mopPrice.toString() ?? "",
                                                        maxLines: 2,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: FontConstant.helveticaBold.copyWith(color: primaryColor, fontSize: font_12.sp)),
                                                    products.discount == "0"
                                                        ? Container()
                                                        : Padding(
                                                            padding: EdgeInsets.symmetric(horizontal: size_5.w),
                                                            child: Text(translation(context).lbl_rupee + products.landingPrice.toString(),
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
                                              products.discount == "0"
                                                  ? Container()
                                                  : Text(products.discount.toString() + translation(context).lbl_off,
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
                                                          imageUrl: "${ApiConstant.imageBaseUrl}" "${products.shopLogo ?? ""}",
                                                          placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                                          errorWidget: (context, url, error) => const ImageErrorWidget(),
                                                        )),
                                                    Text(
                                                      products.shopName ?? "",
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
                                  ),
                                ),
                              );
                            })
                        : WidgetNoDataFound(),
              ),
            ],
          )),
    );
  }
}
