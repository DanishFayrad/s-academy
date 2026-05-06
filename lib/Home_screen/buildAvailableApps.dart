import 'package:flutter/cupertino.dart';
import '../App_colors.dart';
import 'buildappicon.dart';
import 'package:flutter/material.dart';
Widget buildAvailableApps() {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: AppConstant.cardColor,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Salveowell Available Apps',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'We cover everything you need to build your first website. From creating your first page through to uploading your website to the internet.',
          style: TextStyle(
            color:  AppConstant.textGrey,
            fontSize: 11,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        // App icons row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildAppIcon('assets/images/Salveowell.png', 'Salveowell'),
            buildAppIcon('assets/images/Swapp.png', 'Swapp'),
            buildAppIcon('assets/images/logo.png', 'S-Academy'),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Image.asset(
                'assets/images/Download.png',
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}