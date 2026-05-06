import 'package:flutter/material.dart';

class CourseImageHeader extends StatelessWidget {
  final dynamic controller;

  const CourseImageHeader(BuildContext context, {
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Course Thumbnail
        Image.asset(
          'assets/images/course_1.png',
          width: double.infinity,
          height: 240,
          fit: BoxFit.cover,
        ),

        Container(
          width: double.infinity,
          height: 90,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.6),
                Colors.transparent,
              ],
            ),
          ),
        ),

        // Custom Back Button
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          left: 20,
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.black.withOpacity(0.5),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: Colors.white,
              ),
              onPressed: () => controller.goBack(),
            ),
          ),
        ),
      ],
    );
  }
}