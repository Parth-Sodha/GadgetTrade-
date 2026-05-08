import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';

class CustomLoadingIndicator extends StatelessWidget {
  final double? width;
  final double? height;
  final bool? isDisMissile;

  const CustomLoadingIndicator({
    super.key,
    this.width,
    this.height,
    this.isDisMissile = false,
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => isDisMissile!,
      child: Center(
        child: SizedBox(
          width: width ?? 30.h,
          height: height ?? 30.h,
          child: const CircularProgressIndicator(color: primaryColor),
        ),
      ),
    );
  }
}

class ImageErrorWidget extends StatelessWidget {
  const ImageErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(clipBehavior: Clip.antiAlias, decoration: const BoxDecoration(color: colorWhite), child: Center(child: Icon(Icons.info_outline_rounded))
        // child: Image.asset(AppImages.appLogo, fit: BoxFit.fill)
        );
  }
}
