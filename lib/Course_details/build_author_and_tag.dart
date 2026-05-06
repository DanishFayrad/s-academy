
import 'package:flutter/cupertino.dart';
import '../App_colors.dart';

Widget buildAuthorAndTag() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        'by Reach Yanes',
        style: TextStyle(color: AppConstant.textGrey, fontSize: 13),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppConstant.greenAccent.withOpacity(0.15),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppConstant.greenAccent.withOpacity(0.3)),
        ),
        child: Text(
          'Free',
          style: TextStyle(
            color: AppConstant.greenAccent,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  );
}