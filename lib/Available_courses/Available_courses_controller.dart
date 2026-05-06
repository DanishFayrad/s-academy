import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class AvailableCoursesController extends GetxController {
  // Manage Bottom Navigation Bar state (defaults to Discover/0)
  final currentIndex = 0.obs;

  void changeTabIndex(int index) {
    currentIndex.value = index;
    // Add logic to switch tabs or navigate if needed
  }

  void goBack() {
    Get.back();
  }
}