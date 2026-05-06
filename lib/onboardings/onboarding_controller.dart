import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_academy/user%20auth/sign_up_screen.dart';

/// GetX Controller for onboarding state management
class OnboardingController extends GetxController {
  final currentIndex = 0.obs;

  final List<OnboardingModel> onboardingData = [
    OnboardingModel(
      title: 'Come along with "Salveowell"',
      description:
      'S-Academy is a platform where CEO Reach Yanes Teach & gives information',
      image: 'assets/images/b1.png',
    ),
    OnboardingModel(
      title: 'Come along with "Salveowell"',
      description:
      'S-Academy is a platform where CEO Reach Yanes Teach & gives information',
      image: 'assets/images/b2.png',
    ),
    OnboardingModel(
      title: 'Come along with "Salveowell"',
      description:
      'S-Academy is a platform where CEO Reach Yanes Teach & gives information',
      image: 'assets/images/b3.png',
    ),
  ];

  void nextPage(PageController controller) {
    if (currentIndex.value < onboardingData.length - 1) {
      currentIndex.value++;
      controller.animateToPage(
        currentIndex.value,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipToSignUp() {
    Get.to(SignUpScreen());
}

  void getStarted() {
    Get.to(SignUpScreen());
  }
}

/// Model for onboarding data
class OnboardingModel {
  final String title;
  final String description;
  final String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}