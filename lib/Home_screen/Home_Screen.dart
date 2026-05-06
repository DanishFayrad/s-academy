import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_academy/App_colors.dart';
import '../navbar.dart';
import 'buildAvailableApps.dart';
import 'build_academy_banner.dart';
import 'build_available_courses.dart';
import 'build_header.dart';
import 'build_instructor_card.dart';
import 'build_product_banner.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final HomeController controller = Get.put(HomeController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstant.appBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(),
              const SizedBox(height: 24),
              buildAcademyBanner(),
              const SizedBox(height: 32),
              buildAvailableCourses(),
              const SizedBox(height: 32),
              buildInstructorCard(),
              const SizedBox(height: 32),
              buildProductBanner(),
              const SizedBox(height: 32),
              buildAvailableApps(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(),
    );
  }
}




