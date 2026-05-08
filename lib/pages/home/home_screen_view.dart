import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/common_indicator_dialog.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/custom_sqaure_button.dart';
import 'package:gadge_trade_plus/common/custom_text_field.dart';
import 'package:gadge_trade_plus/common/image_slider.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/main.dart';
import 'package:gadge_trade_plus/pages/home/home_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:gadge_trade_plus/utils/storage_utils.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      extendBody: false,
      resizeToAvoidBottomInset: false,
      drawerEnableOpenDragGesture: true,
      drawer: const DrawerClass(),
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        backgroundColor: colorWhite,
        leading: CustomSquareButton(
          leftMargin: size_15.w,
          icon: icMenu,
          onTap: () {
            controller.scaffoldKey.currentState?.openDrawer();
          },
        ),
        title: Obx(() => GestureDetector(
              onTap: () {
                removeFocus();
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(controller.userName.value ?? "", style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_13.sp)),
                  Text(controller.address.value ?? "",
                      maxLines: 2,
                      style: FontConstant.helveticaRegular.copyWith(color: colorBlack, fontSize: font_10.sp, overflow: TextOverflow.ellipsis)),
                ],
              ),
            )),
        actions: [
          GestureDetector(
                  onTap: () {
                    removeFocus();
                    Get.toNamed(Routes.notification);
                  },
                  child: SvgPicture.asset(icNotification))
              .paddingOnly(right: size_15.w),
        ],
      ),
      body: SingleChildScrollView(
        physics: const ScrollPhysics(),
        child: Obx(() => Column(
              children: [
                CustomTextField(
                  controller: controller.searchController.value,
                  hintText: translation(context).lbl_search,
                  suffixIconMinWidth: size_40.w,
                  suffixIconMaxWidth: size_48.w,
                  borderColor: Colors.transparent,
                  fillColor: colorF1F5F6,
                  filled: true,
                  onTap: (){
                    Get.toNamed(Routes.search);
                    removeFocus();
                  },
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
                      Get.toNamed(Routes.search);
                      removeFocus();
                    },
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    top: size_20.h,
                  ),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size_10.r),
                  ),
                  child: controller.sliderList.value.isNotEmpty
                      ? ImageSlideshow(
                          height: imageRatio(padding: size_15.w, ratio1: 1000, ratio2: 550),
                          // height: (Get.width - size_30.h) / 2,
                          indicatorColor: Colors.grey,
                          indicatorBackgroundColor: Colors.white,
                          autoPlayInterval: 4000,
                          isLoop: true,
                          children: List.generate(
                            controller.sliderList.value.length,
                            (index) => CachedNetworkImage(
                              fit: BoxFit.fill,
                              imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.sliderList.value[index].image ?? " "}",
                              placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                              errorWidget: (context, url, error) => const ImageErrorWidget(),
                            ),
                          ))
                      : Container(),
                ),
                Align(
                    alignment: Alignment.centerRight,
                    child: ClickableWidget(
                      onTap: () {
                        Get.toNamed(Routes.brand, arguments: controller.companyList);
                      },
                      child: Text(translation(context).lbl_view_all,
                          style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)),
                    )).paddingOnly(top: size_10.h, bottom: size_5.h),
                SizedBox(
                  height: size_50.h,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.companyList.length,
                      itemBuilder: (context, index) {
                        return ClickableWidget(
                          onTap: () {
                            Get.toNamed(Routes.model, arguments: controller.companyList[index]);
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: size_10.w),
                              decoration: BoxDecoration(
                                boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                                color: colorWhite,
                                borderRadius: BorderRadius.circular(size_10.r),
                              ),
                              child: Center(
                                  child: Text(controller.companyList[index].companyName ?? "",
                                      style: FontConstant.helveticaMedium.copyWith(color: colorBlack))),
                            ),
                          ),
                        );
                      }),
                ),
                Row(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(translation(context).lbl_newly_added, style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)),
                  ClickableWidget(
                      onTap: () {
                        Get.toNamed(Routes.newlyAddedAll, arguments: {"CompanyData": null, "isFrom": "NewlyAddedViewAll"});
                      },
                      child: Text(translation(context).lbl_view_all,
                          style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)))
                ]).paddingOnly(top: size_10.h),
                AspectRatio(
                  aspectRatio: 16 / 13.5,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.productsList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return ClickableWidget(
                          onTap: () {
                            Get.toNamed(Routes.mobileDetails, arguments: {"productDetails": controller.productsList[index],"isFromShopDetails":false});
                          },
                          child: Padding(
                            padding: EdgeInsets.only(right: size_10.w, top: size_10.h, bottom: size_10.h, left: size_1.w),
                            child: Container(
                              width: size_180.w,
                              decoration: BoxDecoration(
                                boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                                color: colorWhite,
                                borderRadius: BorderRadius.circular(size_10.r),
                              ),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Container(
                                    height: size_115.h,
                                    // width: size_150.w,
                                    margin: EdgeInsets.only(bottom: size_12.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(size_10.r)),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: controller.productsList[index].attachments!.isNotEmpty
                                        ? CachedNetworkImage(
                                            fit: BoxFit.fill,
                                            imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.productsList[index].attachments?[0].image ?? " "}",
                                            placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                            errorWidget: (context, url, error) => const ImageErrorWidget(),
                                          )
                                        : Container()),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                  child: Text(
                                    controller.productsList[index].company ?? "",
                                    style: FontConstant.helveticaMedium.copyWith(color: colorGrey, fontSize: font_12.sp),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                  child: Text(
                                    controller.productsList[index].companyModel ?? "",
                                    style: FontConstant.helveticaRegular.copyWith(color: colorBlack, fontSize: font_13.sp),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: size_10.w),
                                  child: Row(
                                    children: [
                                      Text(translation(context).lbl_rupee + controller.productsList[index].mopPrice.toString() ?? "",
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: FontConstant.helveticaBold.copyWith(color: primaryColor, fontSize: font_13.sp)),
                                      controller.productsList[index].discount == "0"
                                          ? Container()
                                          : Padding(
                                              padding: EdgeInsets.symmetric(horizontal: size_5.w),
                                              child: Text(translation(context).lbl_rupee + controller.productsList[index].landingPrice.toString(),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: FontConstant.helveticaRegular
                                                      .copyWith(color: color888B8B, fontSize: font_11.sp, decoration: TextDecoration.lineThrough)),
                                            ),
                                    ],
                                  ),
                                ),
                                controller.productsList[index].discount == "0"
                                    ? Container()
                                    : Text(controller.productsList[index].discount.toString() + translation(context).lbl_off,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: FontConstant.helveticaMedium.copyWith(color: Colors.green, fontSize: font_10.sp))
                                        .paddingSymmetric(horizontal: size_10.w),
                                Padding(
                                  padding: EdgeInsets.only(left: size_10.w, right: size_10.w, top: size_5.h),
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
                                            imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.productsList[index].shopLogo ?? " "}",
                                            placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                            errorWidget: (context, url, error) => const ImageErrorWidget(),
                                          )),
                                      Text(
                                        controller.productsList[index].shopName ?? "",
                                        style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_11.sp),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ).paddingSymmetric(horizontal: size_5.w),
                                    ],
                                  ),
                                ),
                              ]),
                            ),
                          ),
                        );
                      }),
                ),
                Row(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text("Top Vendors", style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)),
                  ClickableWidget(
                      onTap: () {
                        Get.toNamed(Routes.topVendorAll);
                      },
                      child: Text(translation(context).lbl_view_all,
                          style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)))
                ]).paddingOnly(top: size_10.h),
                SizedBox(
                  height: size_100.h,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.vendorsList.length,
                      itemBuilder: (context, index) {
                        return ClickableWidget(
                          onTap: () {
                            Get.toNamed(Routes.shopDetails, arguments: controller.vendorsList.value[index].userId);
                          },
                          child: Padding(
                            padding: EdgeInsets.only(left: size_1.w, right: size_10.w, top: size_10.h, bottom: size_10.h),
                            child: Container(
                              width: size_200.w,
                              padding: EdgeInsets.symmetric(horizontal: size_10.w),
                              decoration: BoxDecoration(
                                boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                                color: colorWhite,
                                borderRadius: BorderRadius.circular(size_10.r),
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(size_10.r),
                                    child: CachedNetworkImage(
                                      fit: BoxFit.fill,
                                      height: size_50.h,
                                      width: size_55.w,
                                      imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.vendorsList[index].logo ?? ""}",
                                      placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                      errorWidget: (context, url, error) => const ImageErrorWidget(),
                                    ),
                                  ),
                                  SizedBox(width: size_10.w),
                                  Flexible(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(controller.vendorsList[index].shopName ?? "",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: FontConstant.helveticaMedium.copyWith(fontSize: font_13.sp, color: colorBlack)),
                                        Text(controller.vendorsList[index].address ?? "--",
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
                /*  Row(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text("Top Services", style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)),
                  ClickableWidget(
                      onTap: () {
                        Get.toNamed(Routes.services);
                      },
                      child: Text(translation(context).lbl_view_all,
                          style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)))
                ]).paddingOnly(top: size_10.h),
                GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 1.w, childAspectRatio: 0.59.h),
                    itemCount: controller.servicesList.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return ClickableWidget(
                        onTap: () {
                          Get.toNamed(Routes.servicesDetails);
                        },
                        child: Padding(
                          padding: EdgeInsets.only(left: size_1.w, right: size_10.w, top: size_10.h, bottom: size_10.h),
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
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
                                  child: CachedNetworkImage(
                                    fit: BoxFit.fill,
                                    imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.servicesList.value[index].image ?? " "}",
                                    placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                    errorWidget: (context, url, error) => const ImageErrorWidget(),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(controller.servicesList.value[index].name ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaRegular.copyWith(color: colorBlack, fontSize: font_13.sp)),
                                    Row(
                                      children: [
                                        Text(translation(context).lbl_rupee + controller.servicesList[index].mopPrice.toString() ?? "",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: FontConstant.helveticaBold.copyWith(color: primaryColor, fontSize: font_13.sp)),
                                        controller.servicesList[index].discount == "0"
                                            ? Container()
                                            : Text(translation(context).lbl_rupee + controller.servicesList[index].landingPrice.toString(),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: FontConstant.helveticaRegular
                                                        .copyWith(color: color888B8B, fontSize: font_11.sp, decoration: TextDecoration.lineThrough))
                                                .paddingSymmetric(horizontal: size_5.w),
                                      ],
                                    ),
                                    controller.servicesList[index].discount == "0"
                                        ? Container()
                                        : Text(controller.servicesList[index].discount.toString() + translation(context).lbl_off,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: FontConstant.helveticaMedium.copyWith(color: Colors.green, fontSize: font_10.sp)),
                                    Text(controller.servicesList[index].shopName ?? "",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaMedium.copyWith(color: colorA9ABB5, fontSize: font_10.sp)),
                                  ],
                                ).paddingOnly(left: size_10.w, right: size_10.w, bottom: size_5.h),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),*/
              ],
            ).paddingSymmetric(horizontal: size_15.w)),
      ),
    );
  }
}

class DrawerClass extends StatefulWidget {
  const DrawerClass({super.key});

  @override
  State<DrawerClass> createState() => _DrawerClassState();
}

class _DrawerClassState extends State<DrawerClass> {
  HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        backgroundColor: colorWhite,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(size_100.r),
                      child: /*Image.asset(imgMen, width: size_40.h, height: size_40.h, fit: BoxFit.fill)*/
                          CachedNetworkImage(
                        fit: BoxFit.fill,
                        width: size_40.h,
                        height: size_40.h,
                        imageUrl: "${ApiConstant.imageBaseUrl}" "${homeController.userProfile ?? " "}",
                        placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                        errorWidget: (context, url, error) => const ImageErrorWidget(),
                      )).paddingOnly(top: size_15.h),
                ).paddingOnly(left: size_15.w, right: size_15.w),
                Padding(
                  padding: EdgeInsets.only(top: size_10.h, right: size_15.w),
                  child: Row(
                    children: [
                      Text(homeController.userName.value ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FontConstant.helveticaSemiBold.copyWith(color: colorBlack, fontSize: font_18.sp)),
                      CustomButton(
                        color: colorF7F7F9,
                        borderRadius: size_100.r,
                        borderColor: colorF7F7F9,
                        height: size_18.h,
                        width: size_18.h,
                        leftMargin: size_10.w,
                        childWidget: Icon(Icons.arrow_forward_ios, color: colorBlack, size: font_10.sp),
                        onTap: () {
                          Get.back();
                          Get.toNamed(Routes.profile);
                        },
                      ),
                    ],
                  ),
                ),
              ]),

              const Divider(color: colorCBD3D7),

              DrawerTileView(
                  title: translation(context).lbl_home,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7052EA), Color(0xFFA547DE)],
                        ),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: SvgPicture.asset(imgHome, color: colorWhite).paddingAll(size_5.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                  }),

              // if(isLogin.value)
              DrawerTileView(
                  title: translation(context).lbl_old_mobiles,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2EB80C), Color(0xFF299C0C)],
                        ),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: SvgPicture.asset(imgMobile, color: colorWhite).paddingAll(size_3.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.newlyAddedAll, arguments: {"CompanyData": null, "isFrom": "oldMobile"});
                  }),

              DrawerTileView(
                  title: translation(context).lbl_accessories,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF528FEA), Color(0xFF47A8DE)],
                        ),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: SvgPicture.asset(imgAccessories, color: colorWhite).paddingAll(2)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.accessories);
                  }),

              /*   DrawerTileView(
                  title: translation(context).lbl_repairing_services,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF5B73F), Color(0xFFFB9434)],
                        ),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: SvgPicture.asset(icServices, color: colorWhite).paddingAll(size_2.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.services);
                  }),*/

              DrawerTileView(
                  title: translation(context).lbl_offers,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF754C), Color(0xFFED633A)],
                        ),
                        borderRadius: BorderRadius.circular(size_100.r),
                      ),
                      child: SvgPicture.asset(imgOffers, color: colorWhite).paddingAll(size_2.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.offers);
                  }),

              DrawerTileView(
                  title: translation(context).lbl_shop_list,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF9AC9C7), Color(0xFF84B7B7)],
                        ),
                        borderRadius: BorderRadius.circular(size_100.r),
                      ),
                      child: SvgPicture.asset(icShop, color: colorWhite).paddingAll(size_3.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.topVendorAll);
                  }),

              DrawerTileView(
                  title: translation(context).lbl_inquiry,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7429EE), Color(0xFF6018D4)],
                        ),
                        borderRadius: BorderRadius.circular(size_100.r),
                      ),
                      child: SvgPicture.asset(icInquiry, color: colorWhite).paddingAll(size_1.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.inquiry);
                  }),

              DrawerTileView(
                  title: translation(context).lbl_privacy_policy,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEE2993), Color(0xFFC61976)],
                        ),
                        borderRadius: BorderRadius.circular(size_100.r),
                      ),
                      child: SvgPicture.asset(icPrivacy, color: colorWhite).paddingAll(size_1.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.privacyPolicy);
                  }),

              DrawerTileView(
                  title: translation(context).lbl_about_us,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF9CD164), Color(0xFF8FC556)],
                        ),
                        borderRadius: BorderRadius.circular(size_100.r),
                      ),
                      child: SvgPicture.asset(imgAboutUs, color: colorWhite).paddingAll(size_1.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    Get.toNamed(Routes.aboutUs);
                  }),

              DrawerTileView(
                  title: translation(context).lbl_logout,
                  icon: Container(
                      height: size_25.h,
                      width: size_25.h,
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEA5262), Color(0xFFDE4757)],
                        ),
                        borderRadius: BorderRadius.circular(size_100.r),
                      ),
                      child: SvgPicture.asset(imgLogout, color: colorWhite).paddingAll(size_3.r)),
                  onTap: () {
                    homeController.scaffoldKey.currentState?.closeDrawer();
                    homeController.logoutApi();
                  }),

              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}

class DrawerTileView extends StatelessWidget {
  const DrawerTileView({super.key, required this.icon, required this.onTap, required this.title});

  final Function() onTap;
  final Widget icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
        onTap: onTap,
        leading: icon /*SvgPicture.asset(icon, height: 25.h, width: 25.h)*/,
        title: Text(title.tr, style: FontConstant.helveticaMedium));
  }
}

double imageRatio({required double padding, required double ratio1, required double ratio2}) {
  return (((Get.width - padding) / ratio1) * ratio2);
}
