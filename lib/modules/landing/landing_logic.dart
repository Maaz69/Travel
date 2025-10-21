import 'package:get/get.dart';

class LandingLogic extends GetxController {
  int currentPage = 0;

  void onChange(int current) {
    currentPage = current;
    update();
  }
}