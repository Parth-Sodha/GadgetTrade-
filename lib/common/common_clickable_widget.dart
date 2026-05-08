import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ClickableWidget extends GetView {
  Widget child;
  Function()? onTap;
  bool? isClickable;

  ClickableWidget(
      {Key? key, required this.child, required this.onTap, this.isClickable = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GestureDetector(
      onTap: isClickable! ? onTap : null,
      behavior: HitTestBehavior.opaque,
      child: child,
    );
  }
}
