import 'package:flutter/material.dart';
import '../App_colors.dart';

Widget buildAcademyBanner() {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: AppConstant.cardColor,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
            children: [
              const TextSpan(text: 'Learn about ', style: TextStyle(color: Colors.white)),
              TextSpan(text: 'SALVEOWELL\n', style: TextStyle(color:  AppConstant.yellowAccent)),
              const TextSpan(text: 'in ', style: TextStyle(color: Colors.white)),
              TextSpan(text: 'S-Academy', style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Text(
                'Our mission is to help people to find the best solutions with our online course by expert Reach Yanes.',
                style: TextStyle(color:  AppConstant.textGrey, fontSize: 11, height: 1.4),
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor:  AppConstant.yellowAccent,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text('Start Now', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ],
    ),
  );
}

