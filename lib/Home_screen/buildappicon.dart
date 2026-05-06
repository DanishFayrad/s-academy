import 'package:flutter/cupertino.dart';
import '../App_colors.dart';

Widget buildAppIcon(String asset, String label) {
  return Column(
    children: [
      Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(asset, fit: BoxFit.cover),
      ),
      const SizedBox(height: 8),
      Text(label, style: TextStyle(color: AppConstant.textGrey, fontSize: 11)),
    ],
  );
}