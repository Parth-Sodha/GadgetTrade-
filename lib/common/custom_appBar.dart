import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/common/custom_sqaure_button.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_images.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double? toolBarHeight;
  final Widget? title;
  final double? titleSpacing;
  final List<Widget>? actions;
  final bool? isLeading;
  final Widget? leading;
  final bool? centerTitle;
  final Widget? flexibleChild;
  final Color? backgroundColor;
  final Function()? onTap;

  const CustomAppBar({
    super.key,
    this.titleSpacing,
    this.onTap,
    this.toolBarHeight,
    this.title,
    this.flexibleChild,
    this.backgroundColor,
    this.actions,
    this.leading,
    this.isLeading = false,
    this.centerTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      scrolledUnderElevation: 0,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: colorWhite,
        systemNavigationBarColor: colorWhite,
        statusBarIconBrightness: Brightness.dark, // Adjust the brightness of status bar icons
        // statusBarBrightness: Brightness.dark,
      ),
      // backgroundColor: Colors.white,
      toolbarHeight: toolBarHeight ?? 55.h,
      // titleSpacing: titleSpacing ?? 15.w,
      shadowColor: Colors.white,
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leadingWidth: 55.w,
      leading: isLeading != null && isLeading!
          ? CustomSquareButton(
              leftMargin: 15.w,
              icon: icArrowLeft,
              onTap: () => Get.back(),
            )
          : leading,
      title: title,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(toolBarHeight ?? 55.h);
}
