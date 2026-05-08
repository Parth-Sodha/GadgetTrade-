import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final isTimerStopped = false.obs;
  final otp = "";
  late Timer _timer;
  final start = 60.obs;
  final otpController = TextEditingController().obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    startTimer();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _timer.cancel();
  }

  void startTimer() {
    start.value = 60;
    isTimerStopped.value = false;
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer timer) => (){
        if (start.value < 1) {
          timer.cancel();
          isTimerStopped.value = true;
        } else {
          start.value = start.value - 1;
        }
      }
    );
  }
}
