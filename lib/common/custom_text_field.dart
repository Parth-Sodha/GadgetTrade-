import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/constant/app_fonts.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final String? initialValue;
  final String? title;
  final Color? borderColor;
  final Color? errorBorderColor;
  final Color? fillColor;
  final TextEditingController? controller;
  final TextCapitalization? textCapitalization;
  final double? height;
  final double? width;
  final TextStyle? textStyle;
  final TextStyle? titleStyle;
  final double? horizontalMargin;
  final double? topMargin;
  final double? bottomMargin;
  final int? maxLines;
  final bool? obscureText;
  final bool? filled;
  final bool? enabled;
  final bool? readOnly;
  final bool? alignLabelWithHint;
  final Widget? suffixIcon;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final int? maxLength;
  final double? borderRadius;
  final double? suffixIconMaxWidth;
  final double? suffixIconMinWidth;
  final Function(String)? onChanged;
  final Function? onTap;
  final Function? validator;
  final TextStyle? hintStyle;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefix;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final int? minLines;  // Add this property for multiline support
  final bool? expands;

  const CustomTextField({
    super.key,
    this.prefix,
    this.hintText,
    this.labelText,
    this.initialValue,
    this.title,
    this.hintStyle,
    this.borderColor,
    this.validator,
    this.height,
    this.width,
    this.onChanged,
    this.textCapitalization,
    this.filled,
    this.alignLabelWithHint,
    this.fillColor,
    this.errorBorderColor,
    this.borderRadius,
    this.suffixIconMaxWidth,
    this.suffixIconMinWidth,
    this.textStyle,
    this.titleStyle,
    this.controller,
    this.obscureText,
    this.suffixIcon,
    this.maxLines,
    this.minLines,  // Initialize minLines
    this.expands,   // Initialize expands
    this.onTap,
    this.readOnly,
    this.textInputAction,
    this.keyboardType,
    this.horizontalMargin,
    this.topMargin,
    this.bottomMargin,
    this.inputFormatters,
    this.maxLength,
    this.enabled,
    this.focusNode,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: horizontalMargin ?? 0,
          right: horizontalMargin ?? 0,
          top: topMargin ?? 0,
          bottom: bottomMargin ?? 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(title!=null)
          Text(title!.tr, style: titleStyle ?? FontConstant.helveticaMedium.copyWith(color: colorBlack)),
          Container(
            height: height ?? 45.h,
            width: width ?? Get.width,
            alignment: Alignment.center,
            margin: EdgeInsets.only(top: 3.h),
            child: TextFormField(
              focusNode: focusNode,
              textAlign: textAlign ?? TextAlign.start,
              initialValue: initialValue,
              inputFormatters: inputFormatters ?? [],
              controller: controller,
              obscureText: obscureText ?? false,
              enabled: enabled ?? true,
              textInputAction: textInputAction ?? TextInputAction.next,
              keyboardType: keyboardType ?? TextInputType.text,
              textCapitalization: textCapitalization ?? TextCapitalization.sentences,
              onTap: () {
                if(onTap!=null){
                  onTap!.call();
                }
              },
              onChanged: onChanged,
              validator: (value) {
                if (validator != null) {
                  validator!.call(value);
                }
                return null;
              },
              maxLength: maxLength,
              style: textStyle ?? FontConstant.helveticaRegular.copyWith(color: colorBlack),
              readOnly: readOnly ?? false,
              decoration: InputDecoration(
                hintText: hintText,
                counterText: '',
                labelText: labelText,
                alignLabelWithHint: alignLabelWithHint ?? false,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
                    borderSide: BorderSide(width: 1.w, color: borderColor ?? primaryColor)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
                    borderSide: BorderSide(width: 1.w, color: borderColor ?? primaryColor)),
                errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
                    borderSide: BorderSide(width: 1.w, color: errorBorderColor ?? primaryColor)),
                focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.r),
                    borderSide: BorderSide(width: 1.w, color: errorBorderColor ?? primaryColor)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
                    borderSide: BorderSide(width: 1.w, color: borderColor ?? colorDFE6E9)),
                disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
                    borderSide: BorderSide(width: 1.w, color: borderColor ?? colorDFE6E9)),
                fillColor: fillColor ?? primaryColor,
                filled: filled ?? false,
                prefixIcon: prefix,
                // prefixIconConstraints: BoxConstraints(maxWidth: prefix==null?15.w:40.w, minWidth: prefix==null?0:40.w),
                suffixIcon: suffixIcon,
                suffixIconConstraints: BoxConstraints(maxWidth: suffixIconMaxWidth ?? 40.w, minWidth: suffixIconMinWidth ?? 30.w),
                contentPadding: EdgeInsets.all(10.sp),
                hintStyle: hintStyle ?? FontConstant.helveticaMedium.copyWith(color: hintTextColor),
              ),
              maxLines: maxLines ?? null,
              minLines: minLines ?? 1,
              expands: expands ?? false,

              cursorColor: borderColor ?? primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
