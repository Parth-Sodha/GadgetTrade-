import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';

class AnimatedBuildDot extends StatelessWidget {
  const AnimatedBuildDot({
    super.key,
    required this.index,
    required this.currentBannerImageIndex,
  });

  final int index, currentBannerImageIndex;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.linearToEaseOut,
      margin: EdgeInsets.only(right: 5.w),
      height: 4.h,
      width: index == currentBannerImageIndex ? 15.w : 4.h,
      decoration: BoxDecoration(
        color: index == currentBannerImageIndex ? colorWhite : screenBgColor,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: index == currentBannerImageIndex ? colorWhite : screenBgColor),
      ),
    );
  }
}
