import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:get/get.dart';

class CustomButton extends StatelessWidget {
  final double? height;
  final double? width;
  final double? horizontalPadding;
  final double? leftMargin;
  final double? rightMargin;
  final double? topMargin;
  final double? bottomMargin;
  final double? topPadding;
  final double? bottomPadding;
  final double? borderRadius;
  final Color? color;
  final Color? borderColor;
  final String? text;
  final Function() onTap;
  final TextStyle? textStyle;
  final Widget? childWidget;
  final List<BoxShadow>? boxShadow;

  const CustomButton(
      {super.key,
      this.height,
      this.width,
      this.color,
      this.borderColor,
      this.textStyle,
      this.leftMargin,
      this.rightMargin,
      this.horizontalPadding,
      this.topMargin,
      this.bottomMargin,
      this.topPadding,
      this.bottomPadding,
      this.borderRadius,
      this.childWidget,
      this.text,
      this.boxShadow,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 42.h,
        width: width,
        clipBehavior: Clip.antiAlias,
        alignment: Alignment.center,
        margin: EdgeInsets.only(left: leftMargin ?? 0, right: rightMargin ?? 0, top: topMargin ?? 0, bottom: bottomMargin ?? 0),
        padding: EdgeInsets.only(left: horizontalPadding ?? 0, right: horizontalPadding ?? 0, top: topPadding ?? 0, bottom: bottomPadding ?? 0),
        decoration: BoxDecoration(
            color: color ?? primaryColor,
            borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
            border: Border.all(color: borderColor ?? primaryColor, width: 1.w),
            boxShadow: boxShadow),
        child: childWidget ?? Text(text!.tr, style: textStyle ?? FontConstant.helveticaRegular.copyWith(color: colorWhite)),
      ),
    );
  }
}
