import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSquareButton extends StatelessWidget {
  const CustomSquareButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.leftMargin,
    this.rightMargin,
    this.topMargin,
    this.bottomMargin,
    this.backgroundColor,
    this.border,
    this.svgColor,
  });

  final String icon;
  final Function() onTap;
  final double? leftMargin;
  final double? rightMargin;
  final double? topMargin;
  final double? bottomMargin;
  final Color? backgroundColor;
  final Color? svgColor;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
            alignment: Alignment.centerLeft,
            height: 38.w,
            width: 38.w,
            margin: EdgeInsets.only(left: leftMargin ?? 0, right: rightMargin ?? 0, top: topMargin ?? 0, bottom: bottomMargin ?? 0),
            color: backgroundColor ?? Colors.transparent,
            child: SvgPicture.asset(icon, color: svgColor)),
      ),
    );
  }
}
