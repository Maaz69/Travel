import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_ui/modules/onboarding/onboarding_logic.dart';

import '../../utils/colors.dart';
import '../../utils/images.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});


  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingLogic>(
    init: OnBoardingLogic(),
        builder: (logic) {
          return Scaffold(
            body: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Image.asset(
                    Images.onBoardingImage,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 50),
                Container(
                  padding: EdgeInsets.all(90),
                  child: Text('A s p e n', style: TextStyle(fontSize: 60,
                      color: Clr.colorPrimaryText,
                      fontFamily: 'Hiatus',),),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Plan your', style: TextStyle(
                        fontSize: 23, color: Clr.colorPrimaryText,)),
                      Text('Luxurious Vacation', style: TextStyle(
                        fontSize: 35, color: Clr.colorPrimaryText,)),
                      SizedBox(height: 15),
                      SizedBox(
                        height: 70,
                        width: double.infinity,
                        child: ElevatedButton(style: ElevatedButton.styleFrom(
                          foregroundColor: Clr.colorPrimary,
                          backgroundColor: Clr.colorPrimary,
                        ),
                            onPressed: () => logic.onGetStarted(),
                            child: Text('Explore', style: TextStyle(
                                fontSize: 17, color: Clr.colorPrimaryText))),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
    );
    }
}
