import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/app_spacing.dart';
import 'package:food_delivery/core/constants/breakpoints.dart';
import 'package:food_delivery/core/helpers/responsive_grid.dart';
import 'package:food_delivery/models/category_item.dart';
import 'package:food_delivery/models/food_item.dart';
import 'package:food_delivery/pages/food_details/page/food_detalis_page.dart';
import 'package:food_delivery/widgets/category_card.dart';
import 'package:food_delivery/widgets/food_grid_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategoryId = "all";
  List<FoodItem> filteredFood = foodList;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final size = mediaQuery.size;
    final isLandscape = mediaQuery.orientation == Orientation.landscape;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Image.asset(
                  'assets/images/foodak.jpeg',
                  width: double.infinity,
                  height: isLandscape ? size.height * 0.40 : size.height * 0.25,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: AppSpacing.md),
              SizedBox(
                height: 168,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoryList.length,
                  itemBuilder: (context, index) {
                    return CategoryCard(
                      category: categoryList[index],
                      isSelected: selectedCategoryId == categoryList[index].id,
                      onTap: () {
                        setState(() {
                          selectedCategoryId = categoryList[index].id;

                          if (selectedCategoryId == "all") {
                            filteredFood = foodList;
                          } else {
                            filteredFood = foodList
                                .where(
                                  (item) =>
                                      item.categoryId == selectedCategoryId,
                                )
                                .toList();
                          }
                        });
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: AppSpacing.md),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  return GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: filteredFood.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveGrid.gridCount(width),
                      mainAxisSpacing: AppSpacing.md,
                      crossAxisSpacing: AppSpacing.md,
                      childAspectRatio:
                          constraints.maxWidth < AppBreakpoints.mobile
                          ? 0.50
                          : 0.8,
                    ),
                    itemBuilder: (context, index) => InkWell(
                      child: FoodGridItem(foodItem: filteredFood[index]),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                FoodDetalisPage(foodItem: filteredFood[index]),
                          ),
                        ).then((value) => setState(() {}));
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
