import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/common_indicator_dialog.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/image_slider.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/pages/home/home_screen_view.dart';
import 'package:gadge_trade_plus/pages/mobile_details/mobile_details_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class MobileDetailsView extends GetView<MobileDetailsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text("Details", style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
      ),
      body: Obx(() => SingleChildScrollView(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(size_100),
                      child: controller.productDetails.value.attachments?.length != 0
                          ? CachedNetworkImage(
                              fit: BoxFit.fill,
                              height: size_60.h,
                              width: size_60.h,
                              imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.productDetails.value.attachments?[0].image ?? " "}",
                              placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                              errorWidget: (context, url, error) => const ImageErrorWidget(),
                            )
                          : Container()),
                  SizedBox(width: size_10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(controller.productDetails.value.productName ?? "",
                            maxLines: 2, overflow: TextOverflow.ellipsis, style: FontConstant.helveticaSemiBold.copyWith(fontSize: font_15.sp)),
                        SizedBox(height: size_3.h),
                        Row(
                          children: [
                            Text(translation(context).lbl_rupee + controller.productDetails.value.mopPrice.toString() ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: FontConstant.helveticaBold.copyWith(color: primaryColor, fontSize: font_12.sp)),
                            controller.productDetails.value.discount == "0"
                                ? Container()
                                : Padding(
                                    padding: EdgeInsets.symmetric(horizontal: size_5.w),
                                    child: Text(translation(context).lbl_rupee + controller.productDetails.value.landingPrice.toString(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaRegular
                                            .copyWith(color: color888B8B, fontSize: font_11.sp, decoration: TextDecoration.lineThrough)),
                                  ),
                          ],
                        ),
                        controller.productDetails.value.discount == "0"
                            ? Container()
                            : Text(controller.productDetails.value.discount.toString() + translation(context).lbl_off,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: FontConstant.helveticaMedium.copyWith(color: Colors.green, fontSize: font_10.sp))
                                .paddingSymmetric(horizontal: size_10.w),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                margin: EdgeInsets.only(
                  top: size_20.h,
                ),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(size_20.r),
                ),
                child: controller.productDetails.value.attachments?.length != 0
                    ? ImageSlideshow(
                        height: imageRatio(padding: size_10.w, ratio1: 1000, ratio2: 550),
                        indicatorColor: Colors.grey,
                        indicatorBackgroundColor: Colors.black,
                        autoPlayInterval: 4000,
                        isLoop: true,
                        children: List.generate(
                          controller.productDetails.value.attachments?.length ?? 0,
                          (index) {
                            return ClickableWidget(
                              onTap: () {
                                List<String?> imageUrls = controller.productDetails.value.attachments!.map((attachment) => attachment.image).toList();
                                Get.to(() => FullScreenImageView(
                                      images: imageUrls,
                                      initialIndex: index,
                                    ));
                              },
                              child: CachedNetworkImage(
                                fit: BoxFit.contain,
                                imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.productDetails.value.attachments?[index].image}",
                                placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                errorWidget: (context, url, error) => const ImageErrorWidget(),
                              ),
                            );
                          },
                        ),
                      )
                    : Container(),
              ),
              Text("Additional Information", style: FontConstant.helveticaSemiBold.copyWith(fontSize: font_16.sp)).paddingOnly(top: size_15.h),
              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.productDetails.value.additionalInfo?.length,
                  itemBuilder: (context, index) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            child: Text(controller.productDetails.value.additionalInfo?[index].key ?? "",
                                    style: FontConstant.helveticaRegular.copyWith(color: color888B8B))
                                .paddingOnly(top: size_10.h)),
                        Expanded(
                            child: Text(controller.productDetails.value.additionalInfo?[index].value ?? "",
                                    style: FontConstant.helveticaRegular.copyWith(color: color888B8B))
                                .paddingOnly(top: size_10.h)),
                      ],
                    ).paddingOnly(top: size_10.h);
                  }),
              controller.isFromShopDetails.value
                  ? Container()
                  : Text("Shop Details", style: FontConstant.helveticaSemiBold.copyWith(fontSize: font_16.sp)).paddingOnly(top: size_15.h),
              controller.isFromShopDetails.value
                  ? Container()
                  : ClickableWidget(
                      onTap: () {
                        // Get.toNamed(Routes.shopDetails,arguments: controller.productDetails.value.shopId);
                        Get.offNamedUntil(Routes.shopDetails, (route) => route.settings.name == Routes.homePage,
                            arguments: controller.productDetails.value.shopId);
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: size_10.h),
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
                                  borderRadius: BorderRadius.circular(size_10.r),
                                  child: CachedNetworkImage(
                                    fit: BoxFit.fill,
                                    height: size_50.h,
                                    width: size_50.h,
                                    imageUrl: "${ApiConstant.imageBaseUrl}" "${controller.productDetails.value.shopLogo}",
                                    placeholder: (context, url) => CustomLoadingIndicator(height: size_30.h, width: size_30.w),
                                    errorWidget: (context, url, error) => const ImageErrorWidget(),
                                  )),
                              SizedBox(width: size_10.w),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(controller.productDetails.value.shopName ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaMedium.copyWith(color: colorBlack, fontSize: font_12.sp)),
                                    Text(controller.productDetails.value.shopAddress ?? "",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: FontConstant.helveticaMedium.copyWith(color: colorA9ABB5, fontSize: font_10.sp)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
            ]).paddingSymmetric(horizontal: size_10.w),
          )),
    );
  }
}

class FullScreenImageView extends StatefulWidget {
  final List<String?> images;
  final int initialIndex;

  const FullScreenImageView({
    required this.images,
    required this.initialIndex,
  });

  @override
  _FullScreenImageViewState createState() => _FullScreenImageViewState();
}

class _FullScreenImageViewState extends State<FullScreenImageView> {
  late PageController _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
    currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.close, color: colorWhite),
          onPressed: () => Get.back(),
        ),
      ),
      body: Stack(
        children: [
          /* PhotoViewGallery.builder(
            pageController: _pageController,
            itemCount: widget.images.length,
            builder: (context, index) {
              return PhotoViewGalleryPageOptions(
                imageProvider: NetworkImage(widget.images[index] ?? ""),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 2,
                heroAttributes: PhotoViewHeroAttributes(tag: widget.images[index] ?? ""),
              );
            },
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            scrollPhysics: const BouncingScrollPhysics(),
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            loadingBuilder: (context, progress) => Center(
              child: CircularProgressIndicator(
                value: progress == null ? null : progress.cumulativeBytesLoaded / progress.expectedTotalBytes!,
              ),
            ),
            enableRotation: true, // Option to enable image rotation
          ),*/
          PhotoViewGallery.builder(
            pageController: _pageController,
            itemCount: widget.images.length,
            builder: (context, index) {
              return PhotoViewGalleryPageOptions(
                imageProvider: NetworkImage("${ApiConstant.imageBaseUrl}${widget.images[index] ?? ""}"),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 2,
                heroAttributes: PhotoViewHeroAttributes(tag: widget.images[index] ?? ""),
              );
            },
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            scrollPhysics: const BouncingScrollPhysics(),
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            loadingBuilder: (context, progress) => Center(
              child: CircularProgressIndicator(
                value: progress == null ? null : progress.cumulativeBytesLoaded / progress.expectedTotalBytes!,
              ),
            ),
            enableRotation: true,
          ),
          Positioned(
            bottom: 20.0,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.images.length, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  width: currentIndex == index ? 12.0 : 8.0,
                  height: currentIndex == index ? 12.0 : 8.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: currentIndex == index ? Colors.white : Colors.grey,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
