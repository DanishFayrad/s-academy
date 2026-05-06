import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../App_colors.dart';
import '../Available_courses/build_tag.dart';


Widget buildDetailedCourseCard({
  required String imageAsset,
  required String author,
  required String title,
  required String description,
  required double progress,
  required String videosCount,
}) {
  return Container(
    decoration: BoxDecoration(
      color: AppConstant.cardColor,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Thumbnail Image
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Image.asset(
            imageAsset,
            width: double.infinity,
            height: 180,
            fit: BoxFit.cover,
          ),
        ),

        // Card Content
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                author,
                style: TextStyle(color: AppConstant.textGrey, fontSize: 12),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  color: AppConstant.textGrey,
                  fontSize: 12,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),

              // Progress Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: Colors.white.withOpacity(0.1),
                  valueColor: AlwaysStoppedAnimation<Color>(AppConstant.yellowAccent),
                ),
              ),
              const SizedBox(height: 16),

              // Tags
              Row(
                children: [
                  buildTag(
                    text: videosCount,
                    bgColor: AppConstant.purple.withOpacity(0.15),
                    textColor: AppConstant.purple
                    ,
                  ),
                  const SizedBox(width: 10),
                  buildTag(
                    text: 'Free',
                    bgColor: AppConstant.greenAccent.withOpacity(0.15),
                    textColor: AppConstant.greenAccent,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}


