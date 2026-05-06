import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CourseDetailsController extends GetxController {

  void goBack() {
    Get.back();
  }

  void playLesson(int index, String title) {
    print("Playing lesson $index: $title");
    // Add logic to open video player
  }
}