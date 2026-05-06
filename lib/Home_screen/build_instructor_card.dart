
import 'package:flutter/cupertino.dart';

import '../App_colors.dart';

Widget buildInstructorCard() {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: AppConstant.cardColor,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Course Instructor', style: TextStyle(color:  AppConstant.textGrey, fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(
                    'Reach\nYanes',
                    style: TextStyle(color:  AppConstant.purple, fontSize: 28, fontWeight: FontWeight.w900, height: 1.1),
                  ),
                  const SizedBox(height: 8),
                  Text('(CEO)', style: TextStyle(color:  AppConstant.yellowAccent, fontSize: 14, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: SizedBox(
                height: 140,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Positioned(right: 0, top: 0, child: Container(width: 80, height: 100, color:  AppConstant.yellowAccent)),
                    Positioned(left: 10, bottom: 0, child: Container(width: 70, height: 60, color:  AppConstant.purple)),
                    Image.asset('assets/images/ceo.png', height: 140, fit: BoxFit.contain), // Use a PNG with transparent background
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Reach Yanes is the creator of Salveowell Corp and is currently the CEO and Founder of Technowise 360 Inc. She put up the company in 2013 and brought this company from zero to a multi-million company in just a few years.',
          style: TextStyle(color:  AppConstant.textGrey, fontSize: 11, height: 1.5),
        ),
      ],
    ),
  );
}

