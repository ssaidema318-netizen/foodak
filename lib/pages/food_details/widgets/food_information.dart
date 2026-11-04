import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/app_spacing.dart';
import 'package:food_delivery/models/food_item.dart';

class FoodInformation extends StatelessWidget {
  const FoodInformation({super.key, required this.foodItem});
  final FoodItem foodItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                foodItem.name,
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                height: 40,
                width: 150,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B22),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    "EGP ${foodItem.price}",
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 23,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Text(
            "${foodItem.category}",
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: Chip(
                  label: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${"⭐"*foodItem.rating.round()} ${foodItem.rating}",
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        "(${foodItem.reviewCount} Reviews)",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  elevation: 6,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(200),
                  ),
                ),
              ),
              Expanded(
                child: Chip(
                  label: Text("⏲ ${foodItem.cookingTime} min"),
                  labelStyle: TextStyle(fontSize: 20),
                  elevation: 6,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(200),
                  ),
                ),
              ),
              Expanded(
                child: Chip(
                  label: Text("🔥 ${foodItem.calories} kcal"),
                  labelStyle: TextStyle(fontSize: 20),
                  elevation: 6,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(200),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
