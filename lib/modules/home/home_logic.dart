import 'package:get/get.dart';

import '../description/description_view.dart';

class HomeLogic extends GetxController {
  List<String> categories = ['Location', 'Hotels', 'Food', 'Adventure', 'NearBy'];
  String? selectedCategory ;


  void onFuntiontap() {
    Get.to(DescriptionView());
  }

  void onCategoryTap(String cat) {
    selectedCategory = cat;
    print('selected is : $selectedCategory');
    update();
  }
}