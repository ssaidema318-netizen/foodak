import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/app_spacing.dart';
import 'package:food_delivery/models/food_item.dart';
import 'package:food_delivery/pages/food_details/widgets/bottom_action_bar.dart';
import 'package:food_delivery/pages/food_details/widgets/description_section.dart';
import 'package:food_delivery/pages/food_details/widgets/food_information.dart';
import 'package:food_delivery/pages/food_details/widgets/food_top_banner.dart';

class FoodDetalisPage extends StatefulWidget {
  final FoodItem foodItem;
  const FoodDetalisPage({super.key, required this.foodItem});

  @override
  State<FoodDetalisPage> createState() => _FoodDetalisPageState();
}

class _FoodDetalisPageState extends State<FoodDetalisPage> {
  int quantity =1;
  @override
  Widget build(BuildContext context) {
     
    return SafeArea(
      child: Scaffold(
        body: 
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FoodTopBanner(foodItem: widget.foodItem),
              SizedBox(height: AppSpacing.md),
              FoodInformation(foodItem: widget.foodItem),
              SizedBox(height: AppSpacing.md),
              DescriptionSection(foodItem: widget.foodItem),
            ],
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize:
              MainAxisSize.min, // ⚠️ شرط أساسي لمنع خطأ المساحة (Overflow)
          children: [
            // 1. الشريط الأول (مثلاً: شريط الخصم أو العرض)
            Container(
              padding: const EdgeInsets.all(8),

              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 223, 216, 216),
                borderRadius:const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child:Padding(
                padding: const EdgeInsets.only(right: AppSpacing.l,left: AppSpacing.l),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Quantity Selector :",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium!.copyWith(color: Colors.black),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove_circle_outline_sharp,size: 30,),
                          onPressed: () {
                            setState(() {
                              if(quantity>1){quantity--;}
                            });
                          },
                        ),
                        const SizedBox(width: AppSpacing.xs,),
                        Text("$quantity",style: Theme.of(context).textTheme.titleMedium,),
                        const SizedBox(width: AppSpacing.xs,),
                        IconButton(
                          icon: Icon(Icons.add_circle_outline_sharp,size: 30,),
                          onPressed: () {
                            setState(() {
                              quantity++;
                            });
                          },
                        ),
                        
                      ],
                    ),
                  ],
                ),
              ),
            ),
            BottomActionBar(foodItem: widget.foodItem,quantity: quantity,),
          ],
        ),
      ),
    );
  }
}
