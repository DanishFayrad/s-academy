import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_academy/user%20auth/verification/verification_screen.dart';


class SignUpScreen extends StatelessWidget {
  SignUpScreen({Key? key}) : super(key: key);

  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111214), // Dark background matching UI
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // 1. 3D Asset Image
              Image.asset(
                'assets/images/mobile_illustration.png', // Replace with your exact asset path
                height: 180,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 32),

              // 2. Headings
              const Text(
                'Enter Your Mobile Number / Email',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "We'll send you OTP to Continue",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 40),

              // 3. Custom Tab Bar
              _buildCustomTabBar(),
              const SizedBox(height: 24),

              // 4. Dynamic Form Field
              _buildInputField(),
              const SizedBox(height: 32),

              // 5. Continue Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: controller.onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B4EFF), // Vibrant purple
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child:
                  TextButton(
                    onPressed: () { Get.to(VerificationScreen()); },
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the "Phone No" and "Email" custom tab bar
  Widget _buildCustomTabBar() {
    return Obx(() => Row(
      children: [
        Expanded(
          child: _buildTabItem('Phone No', 0),
        ),
        Expanded(
          child: _buildTabItem('Email', 1),
        ),
      ],
    ));
  }

  /// Helper to build individual tabs
  Widget _buildTabItem(String title, int index) {
    final isSelected = controller.selectedTabIndex.value == index;
    return GestureDetector(
      onTap: () => controller.switchTab(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.5),
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          // Tab Underline
          Container(
            height: 3,
            width: double.infinity,
            color: isSelected
                ? const Color(0xFF6B4EFF) // Purple active line
                : const Color(0xFF111214), // Dark grey inactive line
          ),
        ],
      ),
    );
  }

  /// Builds the text field dynamically based on the selected tab
  Widget _buildInputField() {
    return Obx(() {
      final isPhone = controller.selectedTabIndex.value == 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Input Label
          Text(
            isPhone ? 'Phone No' : 'Email Address',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),

          // Custom TextField
          TextField(
            controller: isPhone ? controller.phoneController : controller.emailController,
            keyboardType: isPhone ? TextInputType.phone : TextInputType.emailAddress,
            style: const TextStyle(color: Colors.white, fontSize: 15),
            decoration: InputDecoration(
              hintText: isPhone ? 'Phone No' : 'Enter email',
              hintStyle: TextStyle(
                color: Colors.white.withOpacity(0.3),
                fontSize: 15,
              ),
              prefixIcon: Icon(
                isPhone ? Icons.phone_outlined : Icons.email_outlined,
                color: Colors.white.withOpacity(0.6),
                size: 22,
              ),
              filled: true,
              fillColor: const Color(0xFF262626), // Dark grey text field background
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ],
      );
    });
  }
}


class LoginController extends GetxController {
  // 0 represents 'Phone No', 1 represents 'Email'
  final selectedTabIndex = 0.obs;

  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  void switchTab(int index) {
    selectedTabIndex.value = index;
  }

  void onContinue() {
    // Add your navigation or OTP logic here
    if (selectedTabIndex.value == 0) {
      print('Phone No: ${phoneController.text}');
    } else {
      print('Email: ${emailController.text}');
    }
  }

  @override
  void onClose() {
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }
}