import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:s_academy/user%20auth/Signinscreen.dart';
import 'Verification_controller.dart';

class VerificationScreen extends StatelessWidget {
  VerificationScreen({Key? key}) : super(key: key);

  final VerificationController controller = Get.put(VerificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff111214), // Deep black background
      body: SafeArea(
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
                children: [
                const SizedBox(height: 10),
            // Top Back Button
            Align(
              alignment: Alignment.centerLeft,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white.withOpacity(0.1),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.arrow_back_ios_new,
                      size: 16, color: Colors.white70),
                  onPressed: () => Get.back(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 3D Illustration Asset
            Image.asset(
              'assets/images/verification_illustration.png',
              height: 180,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 40),

            // Headings
            const Text(
              'Verification',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'We have sent a code to your Mobile\nNumber.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 14,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 40),

            // OTP Label
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Enter OTP',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // OTP Input Fields (6 Boxes)
            _buildOtpInput(),

            const SizedBox(height: 32),

            // Verify Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Get.to(SignInScreen()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B4EFF), // Exact purple
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Verify',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Resend Text
            Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
            Text(
            'Didnt receive OTP ? ',
            style: TextStyle(color: Colors.white.withOpacity(0.5)),
      ),
      GestureDetector(
        onTap: controller.resendOtp,
        child: const Text(
          'Resend OTP',
          style: TextStyle(
            color: Color(0xFF6B4EFF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      ],
    ),

    const SizedBox(height: 20),
    const Text('or', style: TextStyle(color: Colors.white30)),
    const SizedBox(height: 20),

    // Skip Button
    SizedBox(
    width: 120,
    height: 50,
    child: OutlinedButton(
    onPressed: () => Get.offAllNamed('/home'),
    style: OutlinedButton.styleFrom(
    side: const BorderSide(color: Colors.white24),
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    ),
    ),
    child: const Text(
    'Skip',
    style: TextStyle(color: Colors.white),
    ),
    ),
    ),
    ],
    ),
    ),
    ),
    );
  }

  Widget _buildOtpInput() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (index) => _otpBox(index)),
    );
  }

  Widget _otpBox(int index) {
    return Container(
      width: 48,
      height: 54,
      decoration: BoxDecoration(
        color: const Color(0xFF222222), // Dark grey box
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [LengthLimitingTextInputFormatter(1)],
        style: const TextStyle(color: Colors.white, fontSize: 18),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            Get.focusScope?.nextFocus();
          } else if (value.isEmpty && index > 0) {
            Get.focusScope?.previousFocus();
          }
        },
        decoration: const InputDecoration(
          border: InputBorder.none,
        ),
      ),
    );
  }
}