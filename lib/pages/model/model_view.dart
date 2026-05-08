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
import 'package:gadge_trade_plus/pages/model/model_controller.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';

class ModelAllView extends GetView<ModelAllController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: CustomAppBar(
        isLeading: true,
        centerTitle: true,
        backgroundColor: colorWhite,
        title: Text(controller.companyList.value.companyName ?? "", style: FontConstant.helveticaMedium.copyWith(fontSize: font_15.sp)),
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
                child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 5.w, childAspectRatio: 1.6.h),
                    itemCount: controller.filteredCompanyModelList.length,
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    itemBuilder: (context, index) {
                      final companyModelList = controller.filteredCompanyModelList.value[index];

                      return ClickableWidget(
                        onTap: () {
                          Get.toNamed(Routes.newlyAddedAll, arguments: {"CompanyData": companyModelList,"isFrom":"ModelView"});
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: size_10.w, vertical: size_10.h),
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [BoxShadow(color: colorGrey.withOpacity(0.2), blurRadius: 5, offset: Offset(0, 2))],
                              color: colorWhite,
                              borderRadius: BorderRadius.circular(size_10.r),
                            ),
                            child: Center(
                              child: Text(companyModelList.modelName ?? "",
                                      maxLines: 3,
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                      style: FontConstant.helveticaMedium.copyWith(fontSize: font_14.sp, color: colorBlack))
                                  .paddingSymmetric(horizontal: size_10.w),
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
