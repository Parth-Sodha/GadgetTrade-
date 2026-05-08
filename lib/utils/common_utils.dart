
import 'package:awesome_top_snackbar/awesome_top_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:gadge_trade_plus/constant/app_size.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constant/app_colors.dart';
import '../constant/app_fonts.dart';


double calculateResponsiveFontSize(BuildContext context, double baseFontSize) {
  // Reference screen size (iPhone X)
  const double referenceScreenWidth = 375.0;
  const double referenceScreenHeight = 812.0;

  // Calculate scaling factors
  double widthScaleFactor =
      MediaQuery.of(Get.context!).size.width / referenceScreenWidth;
  double heightScaleFactor =
      MediaQuery.of(Get.context!).size.height / referenceScreenHeight;

  // Choose the smaller scaling factor to ensure that the text fits on the screen
  double scaleFactor = widthScaleFactor < heightScaleFactor
      ? widthScaleFactor
      : heightScaleFactor;

  // Calculate font size based on the reference font size and the chosen scaling factor
  double fontSize = baseFontSize * scaleFactor;

  // print("fontsize==> $fontSize");

  return fontSize;
}

void snackBarSuccess(
  BuildContext context,
  String message, {
  BoxDecoration? iconWithDecoration,
  Icon? icon,
}) {
  AnimationController? localAnimationController;

  mySnackbar(
    animationDuration: const Duration(milliseconds: 1000),
    reverseAnimationDuration: const Duration(milliseconds: 350),
    displayDuration: const Duration(milliseconds: 2000),
    onAnimationControllerInit: (controller) =>
        localAnimationController = controller,
    dismissType: DismissType.onSwipe,
    dismissDirection: [
      DismissDirection.horizontal,
      DismissDirection.vertical,
      DismissDirection.endToStart,
      DismissDirection.up,
      DismissDirection.startToEnd
    ],
    Overlay.of(context),
    AwesomeTopSnackbar(
      onCloseClick: () {
        localAnimationController?.reverse();
      },
      icon: icon,
      iconWithDecoration: iconWithDecoration,
      message: message,
      textStyle: FontConstant.helveticaBold.copyWith(
          color: colorWhite,
          fontSize: calculateResponsiveFontSize(context, font_15)),
      backgroundColor: primaryColor,
    ),
  );
}

void snackBarError(
  BuildContext context,
  String message, {
  BoxDecoration? iconWithDecoration,
  Icon? icon,
}) {
  AnimationController? localAnimationController;

  mySnackbar(
    animationDuration: const Duration(milliseconds: 1000),
    reverseAnimationDuration: const Duration(milliseconds: 350),
    displayDuration: const Duration(milliseconds: 2000),
    onAnimationControllerInit: (controller) =>
        localAnimationController = controller,
    dismissType: DismissType.onSwipe,
    dismissDirection: [
      DismissDirection.horizontal,
      DismissDirection.vertical,
      DismissDirection.endToStart,
      DismissDirection.up,
      DismissDirection.startToEnd
    ],
    Overlay.of(context),
    AwesomeTopSnackbar(
      onCloseClick: () {
        localAnimationController?.reverse();
      },
      icon: icon,
      iconWithDecoration: iconWithDecoration,
      message: message,
      textStyle: FontConstant.helveticaBold.copyWith(
          color: colorWhite,
          fontSize: calculateResponsiveFontSize(context, font_15)),
      backgroundColor: colorDarkRed,
    ),
  );
}

AppLocalizations translation(BuildContext context) {
  return AppLocalizations.of(context)!;
}

String formatDate(DateTime inputDate) {
  // Define output date format
  final outputFormat = DateFormat('dd MMMM yyyy');

  try {
    // Format the input DateTime object to the desired output format
    return outputFormat.format(inputDate);
  } catch (e) {
    // Return original input if there's an error
    return inputDate.toString();
  }
}

String extractFileName(String filePath) {
  List<String> pathParts = filePath.split('/');
  return pathParts.last;
}

String getValidTillText(String endDateStr) {
  // Parse the end date string to a DateTime object
  DateTime endDate = DateTime.parse(endDateStr);

  // Format the date to 'dd MMMM yyyy' (e.g., '12 September 2025')
  String formattedDate = DateFormat('dd MMMM yyyy').format(endDate);

  // Return the formatted valid till message
  return "Valid till $formattedDate";
}


launchURL(String url) async {
  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url));
  } else {
    throw 'Could not launch $url';
  }
}


