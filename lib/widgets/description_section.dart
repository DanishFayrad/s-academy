import 'package:flutter/material.dart';

class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111214),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(4),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are. Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are. Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are.\n\nOnline learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are.\n\nOnline learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are. Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are. Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are.\n\nOnline learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are. Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are. Online learning offers flexibility, allowing you to learn at your own pace and schedule, no matter where you are.',
                style: TextStyle(
                  color: Colors.white,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}