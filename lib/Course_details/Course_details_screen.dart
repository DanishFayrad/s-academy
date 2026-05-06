
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_academy/App_colors.dart';
import 'Course_details_controller.dart';
import 'build_author_and_tag.dart';
import 'build_image_header.dart';
import 'build_lesson_list.dart';

class CourseDetailsScreen extends StatelessWidget {
  CourseDetailsScreen({Key? key}) : super(key: key);

  final CourseDetailsController controller = Get.put(CourseDetailsController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstant.appBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CourseImageHeader(context, controller: null,),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildAuthorAndTag(),
                  const SizedBox(height: 8),
                  const Text(
                    'Zero To Millionaire',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are.',
                    style: TextStyle(
                      color: AppConstant.textGrey,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.4, // 40% Progress
                      minHeight: 6,
                      backgroundColor: Colors.white.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(
                          AppConstant.yellowAccent),
                    ),
                  ),

                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '6 Lessons',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.access_time, color: AppConstant.textGrey,
                              size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '1hr 20min',
                            style: TextStyle(color: AppConstant.textGrey,
                                fontSize: 12),
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 16),

                  // 4. Lessons List
                  buildLessonsList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


