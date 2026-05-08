import 'package:flutter/material.dart';
import 'package:gadge_trade_plus/common/common_clickable_widget.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:gadge_trade_plus/main.dart';
import 'package:get/get.dart';

class WidgetBackgroundContainer extends GetView {
  Widget child;
  double cornerRadius;
  VoidCallback? onClickAction;
  EdgeInsetsDirectional? paddingContainer;
  EdgeInsetsDirectional? marginContainer;
  bool isNeedToRemoveFocus;
  Color? backgroundColor;
  bool isShowBorder;
  Color? borderColor;
  double? borderWidth;

  WidgetBackgroundContainer(
      {Key? key,
      required this.child,
      required this.cornerRadius,
      this.paddingContainer,
      this.marginContainer,
      this.onClickAction,
      this.isNeedToRemoveFocus = true,
      this.backgroundColor,
      this.isShowBorder = false,
      this.borderColor,
      this.borderWidth})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ClickableWidget(
      child: Container(
        padding: paddingContainer ?? const EdgeInsets.all(0.0),
        margin: marginContainer ?? const EdgeInsets.all(0.0),
        decoration: BoxDecoration(
            color: backgroundColor ?? colorWhite,
            borderRadius: BorderRadius.all(Radius.circular(cornerRadius)),
            border: isShowBorder ? Border.all(width: borderWidth ?? size_1, color: borderColor ?? lightBorderColor) : null),
        child: child,
      ),
      onTap: () {
        if (onClickAction != null) {
          if (isNeedToRemoveFocus) {
            removeFocus();
          }
          onClickAction!();
        }
      },
    );
  }
}
