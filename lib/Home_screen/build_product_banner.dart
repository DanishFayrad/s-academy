
import 'package:flutter/material.dart';
import '../App_colors.dart';

Widget buildProductBanner() {
  return Container(
    decoration: BoxDecoration(
      color:  AppConstant.cardColor,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Image.asset('assets/images/product_banner.png', width: double.infinity, fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstant.yellowAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Buy Salveowell Now', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    ),
  );
}
