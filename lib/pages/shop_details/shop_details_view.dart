import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/common/apply_coupon_tile.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/common_indicator_dialog.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/image_slider.dart';
import 'package:gadge_trade_plus/common/widget_no_data_found.dart';
import 'package:gadge_trade_plus/common/widget_tab_bar.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/home/home_screen_view.dart';
import 'package:gadge_trade_plus/pages/mobile_details/mobile_details_view.dart';
import 'package:gadge_trade_plus/pages/shop_details/model/shop_details_response.dart';
import 'package:gadge_trade_plus/pages/shop_details/shop_details_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class ShopDetailsView extends GetView<ShopDetailsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: colorWhite,
        appBar: CustomAppBar(
          isLeading: true,
          centerTitle: true,
          backgroundColor: colorWhite,
          title: Text(translation(context).lbl_shop_details, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
        ),
        body: Obx(() => Column(
              children: [
                SizedBox(
                  height: imageRatio(padding: size_10.w, ratio1: 1000, ratio2: 550),
                  width: Get.width,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(size_20.r),
                          ),
                          child: controller.attachmentsList.value.isNotEmpty
                              ? ImageSlideshow(
                                  // height: imageRatio(padding: size_10.w, ratio1: 1000, ratio2: 550),
                               indicatorColor: Colors.grey,
                                  indicatorBackgroundColor: Colors.white,
                                  autoPlayInterval: 4000,
                                  isLoop: true,
                                  children: List.generate(
                                      controller.shopDetails.value.attachments?.length ?? 0,
                                      (index) => ClickableWidget(
                                            onTap: () {
                                              List<String?> imageUrls =
                                                  controller.shopDetails.value.attachments!.map((attachment) => attachment.image).toList();

                                              Get.to(() => FullScreenImageView(
                                                    images: imageUrls,
                                                    initialIndex: index,
                                                  ));
                                            },
                                            child: CachedNetworkImage(
                                              fit: BoxFit.fill,
                                              // height: size_150.h,
                                              imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.shopDetails.value.attachments?[index].image}",
                                              placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                              errorWidget: (context, url, error) => const ImageErrorWidget(),
                                            ),
                                          )))
                              : Container(),
                        ),
                      ),
                      Positioned(
                          bottom: -20.h,
                          left: 15.w,
                          height: 45.h,
                          width: 45.h,
                          child: Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                                color: colorWhite,
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(color: colorBlack.withOpacity(0.1), offset: const Offset(0, 5), blurRadius: 5)]),
                            child: CachedNetworkImage(
                              fit: BoxFit.fill,
                              imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.shopDetails.value.logo ?? " "}",
                              placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                              errorWidget: (context, url, error) => const ImageErrorWidget(),
                            ),
                          )),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: size_25.h, left: size_10.w, right: size_10.w),
                  decoration: BoxDecoration(color: colorWhite, border: Border(bottom: BorderSide(color: hintTextColor, width: 0.5.w))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(controller.shopDetails.value.shopName ?? "",
                          maxLines: 2, overflow: TextOverflow.ellipsis, style: FontConstant.helveticaMedium.copyWith(fontSize: font_17.sp)),
                      Row(
                        children: [
                          Expanded(
                            child: Text(controller.shopDetails.value.userName ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B)),
                          ),
                          SizedBox(width: 5.w),
                          ClickableWidget(
                              onTap: () {
                                _showBottomSheet(context, controller.shopDetails.value.timingJson);
                              },
                              child: Text('Hours', style: FontConstant.helveticaRegular.copyWith(fontSize: font_10.sp, color: color888B8B))),
                        ],
                      ),
                      SizedBox(height: size_8.h),
                      Row(
                        children: [
                          SvgPicture.asset(icLocationPin, height: size_15.h, width: size_15.h, color: color888B8B),
                          SizedBox(width: 5.w),
                          Expanded(
                            child: Text("${controller.shopDetails.value.address ?? ""}, ${controller.shopDetails.value.userMobile ?? ""}",
                                maxLines: 10,
                                overflow: TextOverflow.ellipsis,
                                style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B)),
                          ),
                        ],
                      ),
                      SizedBox(height: size_15.h),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                launchURL('tel:${controller.shopDetails.value.userMobile}');
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 40.h,
                                    width: 40.h,
                                    margin: EdgeInsets.only(bottom: 5.h),
                                    decoration: BoxDecoration(shape: BoxShape.circle, color: primaryColor.withOpacity(0.2)),
                                    child: Center(child: SvgPicture.asset(icCalling, color: primaryColor)),
                                  ),
                                  Text(
                                    translation(context).lbl_call,
                                    textAlign: TextAlign.center,
                                    style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                launchURL('mailto:${controller.shopDetails.value.userEmail}');
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 40.h,
                                    width: 40.h,
                                    margin: EdgeInsets.only(bottom: 5.h),
                                    decoration: BoxDecoration(shape: BoxShape.circle, color: primaryColor.withOpacity(0.2)),
                                    child: Center(child: SvgPicture.asset(icMessage, color: primaryColor)),
                                  ),
                                  Text(
                                    translation(context).lbl_email,
                                    textAlign: TextAlign.center,
                                    style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                launchURL(
                                    'https://www.google.com/maps/search/?api=1&query=${controller.shopDetails.value.latitude},${controller.shopDetails.value.longitude}');
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 40.h,
                                    width: 40.h,
                                    margin: EdgeInsets.only(bottom: 5.h),
                                    decoration: BoxDecoration(shape: BoxShape.circle, color: primaryColor.withOpacity(0.2)),
                                    child: Center(child: SvgPicture.asset(icLocationPin, color: primaryColor)),
                                  ),
                                  Text(
                                    translation(context).lbl_direction,
                                    textAlign: TextAlign.center,
                                    style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                launchURL(controller.shopDetails.value.website ?? "");
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 40.h,
                                    width: 40.h,
                                    margin: EdgeInsets.only(bottom: 5.h),
                                    decoration: BoxDecoration(shape: BoxShape.circle, color: primaryColor.withOpacity(0.2)),
                                    child: Center(child: SvgPicture.asset(icWebsite, color: primaryColor)),
                                  ),
                                  Text(
                                    translation(context).lbl_website,
                                    textAlign: TextAlign.center,
                                    style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Share.share('${controller.shopDetails.value.shopName}', subject: 'GadgetTade+');
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 40.h,
                                    width: 40.h,
                                    margin: EdgeInsets.only(bottom: 5.h),
                                    decoration: BoxDecoration(shape: BoxShape.circle, color: primaryColor.withOpacity(0.2)),
                                    child: Center(child: SvgPicture.asset(icShare, color: primaryColor)),
                                  ),
                                  Text(
                                    translation(context).lbl_share,
                                    textAlign: TextAlign.center,
                                    style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp, color: color888B8B),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: size_15.h),
                    ],
                  ),
                ),
                Obx(
                  () => WidgetTabBar(
                      optTab: const <String>[
                        "Offers",
                        "Old Mobiles",
                        "Accessories" /*, "Services"*/
                      ],
                      onTabClick: (value) {
                        controller.changePage(value);
                      },
                      currentPos: controller.currentPage.value),
                ),
                Obx(() => Expanded(
                    child: controller.currentPage.value == 0
                        ? offers()
                        : controller.currentPage.value == 1
                            ? oldMobiles()
                            : controller.currentPage.value == 2
                                ? accessories()
                                : services()))
              ],
            ).paddingSymmetric(horizontal: size_10.w)));
  }

  Widget offers() {
    return controller.shopDetails.value.offers?.length != 0
        ? ListView.builder(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: controller.shopDetails.value.offers?.length ?? 0,
            itemBuilder: (BuildContext context, int index) {
              return /*Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size_20.r),
          ),
          child: Image.asset(
            imgBanner,
            fit: BoxFit.fill,
          ),
        ).paddingSymmetric(horizontal: size_10.w, vertical: size_5.h);*/
                  ApplyCouponTile(
                clipBehavior: Clip.antiAlias,
                childrenPadding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_5.h),
                expandedAlignment: Alignment.centerLeft,
                icon: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: colorWhite,
                    shape: BoxShape.circle,
                    // boxShadow: [BoxShadow(color: colorBlack.withOpacity(0.1), offset: const Offset(0, 5), blurRadius: 5)]
                  ),
                  child: SvgPicture.asset(
                    icDiscount,
                    color: colorBlack,
                  ),
                ).paddingOnly(left: size_5.w),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(controller.shopDetails.value.offers?[index].name ?? "",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack)),
                    Text(getValidTillText(controller.shopDetails.value.offers?[index].endDate ?? ""),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack))
                        .paddingOnly(top: size_5.h)
                  ],
                ),
                children: <Widget>[
                  Text(controller.shopDetails.value.offers?[index].description ?? "",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack))
                ],
              ).paddingSymmetric(horizontal: size_10.w, vertical: size_5.h);
            },
          )
        : WidgetNoDataFound();
  }

  Widget oldMobiles() {
    return controller.shopDetails.value.products?.length != 0
        ? ListView.builder(
            itemCount: controller.shopDetails.value.products?.length ?? 0,
            itemBuilder: (context, index) {
              return ClickableWidget(
                onTap: () {
                  Get.toNamed(Routes.mobileDetails,
                      arguments: {"productDetails": controller.shopDetails.value.products?[index], "isFromShopDetails": true});
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_5.h),
                  child: Container(
                    height: size_90.h,
                    decoration: BoxDecoration(
                      boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 2))],
                      color: colorWhite,
                      borderRadius: BorderRadius.circular(size_10.r),
                    ),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                      Flexible(
                        flex: 25,
                        child: Container(
                            // height: size_115.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(topLeft: Radius.circular(size_10.r), bottomLeft: Radius.circular(size_10.r)),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: controller.shopDetails.value.products?[index].attachments?.length != 0
                                ? CachedNetworkImage(
                                    fit: BoxFit.fill,
                                    height: Get.width,
                                    imageUrl:
                                        "${ApiConstant.imageBaseUrl}" "${controller.shopDetails.value.products?[index].attachments?[0].image ?? " "}",
                                    placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                    errorWidget: (context, url, error) => const ImageErrorWidget(),
                                  )
                                : Container()),
                      ),
                      Flexible(
                        flex: 75,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: size_10.w),
                              child: Text(
                                controller.shopDetails.value.products?[index].productName ?? "",
                                style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: size_10.w),
                              child: Row(
                                children: [
                                  Text(translation(context).lbl_rupee + controller.shopDetails.value.products![index].mopPrice.toString() ?? "",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: FontConstant.helveticaBold.copyWith(color: primaryColor, fontSize: font_12.sp)),
                                  controller.shopDetails.value.products?[index].discount == "0"
                                      ? Container()
                                      : Padding(
                                          padding: EdgeInsets.symmetric(horizontal: size_5.w),
                                          child: Text(
                                              translation(context).lbl_rupee +
                                                      controller.shopDetails.value.products![index].landingPrice.toString() ??
                                                  "",
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: FontConstant.helveticaRegular
                                                  .copyWith(color: color888B8B, fontSize: font_11.sp, decoration: TextDecoration.lineThrough)),
                                        ),
                                ],
                              ),
                            ),
                            controller.shopDetails.value.products?[index].discount == "0"
                                ? Container()
                                : Text(controller.shopDetails.value.products![index].discount.toString() + translation(context).lbl_off,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaMedium.copyWith(color: Colors.green, fontSize: font_10.sp))
                                    .paddingSymmetric(horizontal: size_10.w),
                            Text(
                              controller.shopDetails.value.products?[index].description ?? "",
                              style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_11.sp),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ).paddingSymmetric(horizontal: size_10.w)
                          ],
                        ),
                      )
                    ]),
                  ),
                ),
              );
            })
        : WidgetNoDataFound();
  }

  Widget accessories() {
    return /*GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 5.w, childAspectRatio: 1.6.h),
        itemCount: controller.shopDetails.value.accessoriesCategory?.length ?? 0,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return ClickableWidget(
            onTap: () {
              Get.toNamed(Routes.accessoriesList, arguments: controller.shopDetails.value.accessoriesCategory?[index].id);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 2))],
                  color: colorWhite,
                  borderRadius: BorderRadius.circular(size_10.r),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(controller.shopDetails.value.accessoriesCategory?[index].catName ?? "",
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack))
                      .paddingSymmetric(horizontal: size_10.w),
                ),
              ),
            ),
          );
        })*/
        controller.shopDetails.value.accessories?.length != 0
            ? ListView.builder(
                itemCount: controller.shopDetails.value.accessories?.length ?? 0,
                itemBuilder: (context, index) {
                  final products = controller.shopDetails.value.accessories?[index];

                  return ClickableWidget(
                    onTap: () {
                      Get.toNamed(Routes.mobileDetails,
                          arguments: {"productDetails": controller.shopDetails.value.accessories?[index], "isFromShopDetails": true});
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
                              child: products?.attachments?.length != 0
                                  ? Container(
                                      // height: size_115.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(size_10.r), bottomLeft: Radius.circular(size_10.r)),
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: CachedNetworkImage(
                                        fit: BoxFit.fill,
                                        height: Get.width,
                                        imageUrl: "${ApiConstant.imageBaseUrl}" "${products?.attachments?[0].image ?? " "}",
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
                                      products?.productName ?? "",
                                      style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                    child: Row(
                                      children: [
                                        Text(translation(context).lbl_rupee + products!.mopPrice.toString() ?? "",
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
                                                    style: FontConstant.helveticaRegular
                                                        .copyWith(color: color888B8B, fontSize: font_11.sp, decoration: TextDecoration.lineThrough)),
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
                                ],
                              ),
                            ),
                          )
                        ]),
                      ),
                    ),
                  );
                })
            : WidgetNoDataFound();
  }

  Widget services() {
    return ListView.builder(
        itemCount: 5,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return ClickableWidget(
            onTap: () {
              Get.toNamed(Routes.servicesDetails);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 2))],
                  color: colorWhite,
                  borderRadius: BorderRadius.circular(size_10.r),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(size_12.r),
                      child: Image.asset(
                        imgShop,
                        fit: BoxFit.fill,
                        height: size_50.h,
                        width: size_50.h,
                      ),
                    ),
                    SizedBox(width: size_10.w),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(translation(context).lbl_services_name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FontConstant.helveticaMedium.copyWith(fontSize: font_13.sp, color: colorBlack)),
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
                        ),
                        Text(translation(context).lbl_shop_name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: FontConstant.helveticaMedium.copyWith(color: colorA9ABB5, fontSize: font_10.sp)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  void _showBottomSheet(BuildContext context, TimingJson? timingJson) {
    showModalBottomSheet(
      backgroundColor: colorWhite,
      context: context,
      builder: (BuildContext context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Hours',
              style: FontConstant.helveticaRegular.copyWith(fontSize: font_14.sp),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemCount: timingJson?.days?.length ?? 0,
              itemBuilder: (context, index) {
                var day = timingJson?.days?[index];
                return /*ListTile(
                  title: Text(day?.name ?? ""),
                  subtitle: Text(
                    day?.status == true ? "${day?.fromTime} - ${day?.toTime}" : "Closed",
                  ),
                  leading: Icon(
                    day?.status == true ? Icons.check_circle : Icons.cancel,
                    color: day?.status == true ? Colors.green : Colors.red,
                  ),
                )*/
                    Row(
                  children: [
                    Expanded(
                        child: Text(
                      day?.name ?? "",
                      style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp),
                    )),
                    Expanded(
                      child: Text(
                        day?.status == true ? "${day?.fromTime} - ${day?.toTime}" : "Closed",
                        style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp),
                      ),
                    ),
                  ],
                ).paddingOnly(top: size_10.h);
              },
            ),
          ],
        ).paddingAll(size_16.r);
      },
    );
  }
}
