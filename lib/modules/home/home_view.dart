import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_ui/modules/home/home_logic.dart';
import '../../utils/colors.dart';
import '../../utils/images.dart';
import '../description/description_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeLogic>(
      init: HomeLogic(),
      builder: (logic) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explore',
                            style: TextStyle(
                              fontSize: 14,
                              color: Clr.colorHomePagePrimary,
                            ),
                          ),
                          Text(
                            'Aspen',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Clr.colorHomePagePrimary,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded, color: Clr.colorPrimary),
                          Text(
                            'Aspen, USA',
                            style: TextStyle(
                              fontSize: 14,
                              color: Clr.colorLocation,
                            ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: Clr.colorPrimary),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Container(
                    height: 55,
                    decoration: BoxDecoration(
                      color: Clr.colorSearchBar,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const SearchBar(
                      hintText: 'Find things to do',
                      leading: Icon(Icons.search_rounded),
                    ),
                  ),

                  const SizedBox(height: 25),


                  SizedBox(
                    height: 45,
                    child: ListView.builder(
                      padding: const EdgeInsets.only(left: 5),
                      scrollDirection: Axis.horizontal,
                      itemCount: logic.categories.length,
                      itemBuilder: (context, index) {
                        final category = logic.categories[index];
                        final isSelected = logic.selectedCategory == category;

                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isSelected
                                  ? Colors.white
                                  : Clr.colorSearchBar,
                              foregroundColor: isSelected
                                  ? Clr.colorPrimary
                                  : Clr.colorLocation,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () => logic.onCategoryTap(category),
                            child: Text(category,
                                style: const TextStyle(fontSize: 15)),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Popular',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Clr.colorHomePagePrimary,
                        ),
                      ),
                      Text(
                        'See all',
                        style: TextStyle(
                          fontSize: 13,
                          color: Clr.colorPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildPopularCard(
                        context,
                        image: Images.onHomePopular1,
                        title: 'Alley Palace',
                        rating: '4.1',
                      ),
                      _buildPopularCard(
                        context,
                        image: Images.onHomePopular2,
                        title: 'Coeurdes Alpes',
                        rating: '4.5',
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  Text(
                    'Recommended',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Clr.colorHomePagePrimary,
                    ),
                  ),

                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildRecommendedCard(
                          image: Images.onHomeRecommended1,
                          title: 'Explore Aspen',
                        ),
                        const SizedBox(width: 10),
                        _buildRecommendedCard(
                          image: Images.onHomeRecommended2,
                          title: 'Luxurious Aspen',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPopularCard(BuildContext context,
      {required String image, required String title, required String rating}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DescriptionView()),
        );
      },
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        height: 240,
        width: 170,
        child: Stack(
          children: [
            Image.asset(image,
                fit: BoxFit.cover, width: double.infinity, height: double.infinity),
            Positioned(
              top: 160,
              left: 8,
              child: _buildTag(title),
            ),
            Positioned(
              top: 190,
              left: 8,
              child: _buildRating(rating),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: Image.asset(Images.favIcon, width: 26, height: 26),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Clr.colorTextBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Clr.colorPrimaryText,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildRating(String rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Clr.colorTextBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, color: Colors.yellow, size: 14),
          const SizedBox(width: 5),
          Text(
            rating,
            style: TextStyle(
              color: Clr.colorPrimaryText,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedCard({required String image, required String title}) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(image, height: 120, fit: BoxFit.cover),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              color: Clr.colorHomePagePrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
