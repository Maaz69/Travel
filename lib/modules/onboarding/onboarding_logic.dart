import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:travel_ui/modules/landing/landing_view.dart';

class OnBoardingLogic extends GetxController {
  TextEditingController email = TextEditingController();

  void onGetStarted() {
    Get.to(()=>LandingView());
  }

}