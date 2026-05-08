import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/common/custom_appBar.dart';
import 'package:gadge_trade_plus/common/custom_button.dart';
import 'package:gadge_trade_plus/common/custom_text_field.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/main.dart';
import 'package:gadge_trade_plus/pages/top_services_all/top_services_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class TopServicesView extends GetView<TopServicesController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(translation(context).lbl_top_services, style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
      ),
      body: Column(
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
          ).paddingOnly(left: size_10.w,right: size_10.w,bottom: size_5.h),
          Expanded(
            child: GridView.builder(
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 1.w,  childAspectRatio: 0.67.h),
                itemCount: 10,
                shrinkWrap: true,
                physics: const ScrollPhysics(),
                itemBuilder: (context, index) {
                  return ClickableWidget(
                    onTap: (){
                      Get.toNamed(Routes.servicesDetails);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: const [BoxShadow(color: colorGrey, blurRadius: 13, offset: Offset(0, 4))],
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
                                Text(translation(context).lbl_services_name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack)),
                                Text(translation(context).lbl_services_description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: FontConstant.helveticaMedium.copyWith(color: colorA9ABB5, fontSize: font_10.sp)),
                              ],
                            ).paddingOnly(left: size_5.w, right: size_5.w, bottom: size_5.h),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
