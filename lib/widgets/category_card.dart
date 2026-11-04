import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/app_colors.dart';
import 'package:food_delivery/core/constants/app_spacing.dart';
import 'package:food_delivery/models/category_item.dart';

class CategoryCard extends StatelessWidget {
  final CategoryItem category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: 150,
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [AppColors.primary,],
        // borderRadius: BorderRadius.circular(100),
        // border: Border.all(color: Colors.black),
        color: isSelected ? Color(0xFFFF6B22) : Colors.white,
      ),
      child: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  category.icon,
                  color: isSelected ? Colors.white : Color(0xFFFF6B22),
                ),
                SizedBox(height: AppSpacing.l,),
                Text(
                   textAlign: TextAlign.center,
                  "${category.title}",
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
