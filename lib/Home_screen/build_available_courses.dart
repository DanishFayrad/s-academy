import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_academy/Available_courses/Available_courses.dart';
import '../App_colors.dart';
import 'build_course_card.dart';

Widget buildAvailableCourses() {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Available Courses',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            'View All',
            style: TextStyle(color: AppConstant.purple, fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
      const SizedBox(height: 16),
      SizedBox(
        height: 220,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [

             GestureDetector(
               onTap: () {Get.to(AvailableCoursesScreen()); },
               child: buildCourseCard(
                  image: 'assets/images/course_1.png',
                  title: 'Zero To Millionaire',
                  author: 'By Reach Yanes',
                  videos: '8 Videos',
                ),
             ),

            const SizedBox(width: 16),
            buildCourseCard(
              image: 'assets/images/course_2.png',
              title: 'Salveo VS Other Brands',
              author: 'By Reach Yanes',
              videos: '6 Videos',
            ),
          ],
        ),
      ),
    ],
  );
}
