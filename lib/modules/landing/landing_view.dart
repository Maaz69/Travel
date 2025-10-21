import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import '../../utils/colors.dart';
import '../../utils/images.dart';
import '../home/home_view.dart';
import 'landing_logic.dart';

class LandingView extends StatelessWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LandingLogic>(
      init: LandingLogic(),
      builder: (logic) {
        print('called');
        var list = [
          HomeView(),
          Container(child: Text('Fav'),),
          Container(child: Text('Cart'),),
          Container(child: Text('Notification'),)
        ];
        return Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: logic.currentPage,
            selectedItemColor: Clr.colorPrimary,
            unselectedItemColor: Clr.colorPrimaryText,
            onTap: logic.onChange,
            items: <BottomNavigationBarItem>[
              buildBottomNavigationBarItem(icon: Images.homeIcon, isSelected: logic.currentPage == 0,),
              buildBottomNavigationBarItem(icon: Images.ticketIcon,isSelected: logic.currentPage == 1 ),
              buildBottomNavigationBarItem(icon: Images.heartIcon,isSelected: logic.currentPage == 2),
              buildBottomNavigationBarItem(icon: Images.profileIcon,isSelected: logic.currentPage == 3),
            ],
          ),
          body: SafeArea(child: list[logic.currentPage]),
        );
      },
    );
  }

  BottomNavigationBarItem buildBottomNavigationBarItem({required String icon,required bool isSelected}) {
    return BottomNavigationBarItem(
      backgroundColor: Colors.white,
        icon: Image.asset(icon,width: 24,height: 24,fit: BoxFit.scaleDown,color: isSelected ? Clr.colorPrimary : Clr.colorLocation,),
        label: "Home"
    );
  }

}
