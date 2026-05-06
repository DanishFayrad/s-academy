import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../App_colors.dart';
import 'build_tag.dart';

Widget buildCourseCard({
  required String image,
  required String title,
  required String author,
  required String videos,
}) {
  return Container(
    width: 220,
    decoration: BoxDecoration(
      color:  AppConstant.cardColor,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: Image.asset(image, height: 120, width: double.infinity, fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(author, style: TextStyle(color: AppConstant.textGrey, fontSize: 10)),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  buildTag(videos, AppConstant.cardColor.withOpacity(0.2),  AppConstant.cardColor),
                  const SizedBox(width: 8),
                  buildTag('Free', Colors.green.withOpacity(0.2), Colors.green),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
