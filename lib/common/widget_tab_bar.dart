import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/common/common_background_container.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:get/get.dart';

import '../constant/app_fonts.dart';

class WidgetTabBar extends GetView {
  List<String> optTab;
  Function(int) onTabClick;
  int currentPos;

  WidgetTabBar({Key? key, required this.optTab, required this.onTabClick, required this.currentPos}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return WidgetBackgroundContainer(
        cornerRadius: 0,
        // backgroundColor: colorGrey.withOpacity(0.3),
        // paddingContainer: const EdgeInsetsDirectional.all(size_5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: listWidgetOptTab(context),
        ));
  }

  List<Widget> listWidgetOptTab(BuildContext context) {
    var listWidget = <Widget>[];
    for (int i = 0; i < optTab.length; i++) {
      listWidget.add(Expanded(
          child: WidgetBackgroundContainer(
        cornerRadius: 0,
        paddingContainer: const EdgeInsetsDirectional.all(size_12),
        child: Center(
          child: Column(
            children: [
              Text(optTab[i],
                  style: FontConstant.helveticaMedium.copyWith(color: primaryColor, fontSize: font_10.sp),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true),
              Divider(
                color: i == currentPos ? primaryColor : colorWhite,
              )
            ],
          ),
        ),
        onClickAction: () {
          onTabClick(i);
        },
      )));
    }

    return listWidget;
  }
}

/*   Obx(() => WidgetTabBar(
                      optTab: const <String>["lblNewOrders", "lblCompleted", "lblCancelled"],
                      onTabClick: (value) {
                        controller.changePage(value);
                      },
                      currentPos: controller
                          .currentPage.value)).paddingSymmetric(horizontal: size_16),*/
