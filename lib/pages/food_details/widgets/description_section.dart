import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/app_spacing.dart';
import 'package:food_delivery/models/food_item.dart';

class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key, required this.foodItem});
  final FoodItem foodItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Description",
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            foodItem.description,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.black),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            "Ingredients",
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 100,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: foodItem.ingredients.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsetsGeometry.all(AppSpacing.lg),
                  child: Chip(
                    label: Text(foodItem.ingredients[index]),
                    
                    labelStyle: TextStyle(fontSize: 20),
                    elevation: 6,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(200),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
