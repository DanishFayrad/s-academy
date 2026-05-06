import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavController extends GetxController {
  var currentIndex = 0.obs;

  void changeTabIndex(int index) {
    currentIndex.value = index;
  }
}

class CustomBottomNavBar extends StatelessWidget {
  CustomBottomNavBar({Key? key}) : super(key: key);

  // Instantiating the controller here fixes the undefined error
  final NavController controller = Get.put(NavController());

  @override
  Widget build(BuildContext context) {
    return Container(
      // The dark gray background color from your screenshot
      decoration: const BoxDecoration(
        color: Color(0xFF3A3B40),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: Obx(
              () => BottomNavigationBar(
            backgroundColor: Colors.transparent, // Let the Container color show through
            elevation: 0, // Remove shadow to keep it flat
            type: BottomNavigationBarType.fixed,
            currentIndex: controller.currentIndex.value,
            onTap: controller.changeTabIndex,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white.withOpacity(0.5),
            selectedFontSize: 11,
            unselectedFontSize: 11,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            items: [
              BottomNavigationBarItem(
                // Unselected State
                icon: const Padding(
                  padding: EdgeInsets.only(bottom: 6, top: 10),
                  child: Icon(Icons.explore, size: 26),
                ),
                // Selected State (Custom white circle with dark icon)
                activeIcon: Padding(
                  padding: const EdgeInsets.only(bottom: 6, top: 10),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.explore,
                      color: Color(0xFF3A3B40), // Match the navbar background
                      size: 20,
                    ),
                  ),
                ),
                label: 'Discover',
              ),
              const BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 6, top: 10),
                  child: Icon(Icons.search, size: 26),
                ),
                label: 'Search',
              ),
              const BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 6, top: 10),
                  child: Icon(Icons.notifications, size: 26),
                ),
                label: 'Notifications',
              ),
              const BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 6, top: 10),
                  child: Icon(Icons.person, size: 26),
                ),
                label: 'Account',
              ),
            ],
          ),
        ),
      ),
    );
  }
}