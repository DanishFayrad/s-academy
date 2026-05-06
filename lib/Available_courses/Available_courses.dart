import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_academy/App_colors.dart';
import 'package:s_academy/Course_details/Course_details_screen.dart';
import 'package:s_academy/Home_screen/Home_Screen.dart';
import 'package:s_academy/navbar.dart';
import '../Available_courses/build_header.dart';
import 'Available_courses_controller.dart';
import 'build_detailed_course_card.dart';

class AvailableCoursesScreen extends StatelessWidget {
  AvailableCoursesScreen({Key? key}) : super(key: key);

  final AvailableCoursesController controller = Get.put(
      AvailableCoursesController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstant.appBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // 1. Custom Header
            CourseHeader(onBack: HomeScreen.new),
            const SizedBox(height: 20),

            // 2. Scrollable Course List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                children: [


                    GestureDetector(
                      onTap: () { Get.to(CourseDetailsScreen()); },
                      child: buildDetailedCourseCard(
                        imageAsset: 'assets/images/course_1.png',
                        author: 'by Reach Yanes',
                        title: 'Zero To Millionaire',
                        description: 'Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are.',
                        progress: 0.4,
                        // 40% progress
                        videosCount: '8 Videos',
                      ),
                    ),

                  const SizedBox(height: 20),
                  buildDetailedCourseCard(
                    imageAsset: 'assets/images/course_2.png',
                    author: 'by Reach Yanes',
                    title: 'SALVEO VS OTHER BRANDS',
                    description: 'Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are.',
                    progress: 0.0,
                    // 0% progress,
                    videosCount: '6 Videos',
                  ),
                  const SizedBox(height: 20), // Bottom padding
                ],
              ),
            ),
          ],
        ),
      ),
      // 3. Bottom Navigation Bar
      bottomNavigationBar: CustomBottomNavBar(),
    );
  }
}

