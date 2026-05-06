import 'package:get/get.dart';
import 'package:flutter/material.dart';

class VerificationController extends GetxController {
  final otpController = TextEditingController();
  final FocusNode focusNode = FocusNode();

  void verifyOtp() {
    print("Verifying OTP: ${otpController.text}");
    // Add logic to navigate to next screen
  }

  void resendOtp() {
    print("Resending OTP...");
  }

  @override
  void onClose() {
    otpController.dispose();
    focusNode.dispose();
    super.onClose();
  }
}