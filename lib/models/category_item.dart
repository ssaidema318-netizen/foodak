import 'package:flutter/material.dart';
class CategoryItem {
  final String id;
  final String title;
  final IconData icon;


  const CategoryItem({
    required this.id,
    required this.title, required this.icon,
  });
}


const List<CategoryItem> categoryList = [

  CategoryItem(
    id: "all",
    title: "All",
    icon: Icons.apps,
  ),

  CategoryItem(
    id: "fast_food",
    title: "Fast Food",
    icon: Icons.fastfood,
  ),

  CategoryItem(
    id: "italian",
    title: "Italian",
    icon: Icons.local_pizza,

  ),

  CategoryItem(
    id: "healthy",
    title: "Healthy",
    icon: Icons.eco,
  ),

  CategoryItem(
    id: "dessert",
    title: "Dessert",
    icon: Icons.icecream,
  ),

  CategoryItem(
    id: "middle_eastern",
    title: "Middle Eastern",
    icon: Icons.set_meal,
  ),

];