import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';

class ProfileItems extends StatelessWidget {
  const ProfileItems({super.key,required this.title,required this.subTitle,required this.icon});
  final String icon;
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: size_3.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(icon),
          SizedBox(width: size_10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,style: FontConstant.helveticaRegular.copyWith(fontSize: font_12.sp)),
                Text(subTitle,style: FontConstant.helveticaMedium),
              ],
            ),
          )
        ],
      ),
    );
  }
}