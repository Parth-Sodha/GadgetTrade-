import 'package:flutter/material.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/utils/common_utils.dart';
import 'package:get/get.dart';


class WidgetNoDataFound extends GetView {
  String? notDataMsg;

  WidgetNoDataFound({super.key, this.notDataMsg});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
      notDataMsg ?? translation(context).no_data_found,
      textAlign: TextAlign.center,
      style: FontConstant.helveticaMedium
          .copyWith(color: colorBlack, fontSize: font_16),
    ));
  }
}
