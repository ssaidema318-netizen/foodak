import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/breakpoints.dart';
import 'package:food_delivery/models/food_item.dart';
// import 'package:food_delivery/pages/favorite_page.dart';

class FavoriteItem extends StatefulWidget {
  const FavoriteItem({super.key, required this.food, required this.onRemove,  required this.onTap});
  final FoodItem food;
  final VoidCallback onRemove;
  final VoidCallback onTap;


  @override
  State<FavoriteItem> createState() => _FavoriteItemState();
}

class _FavoriteItemState extends State<FavoriteItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap:widget.onTap,
          
          child: Card(
            child: LayoutBuilder(
              builder: (context, constraints) => Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      15,
                    ), // حدد درجة الدوران اللي تحبها
                    child: Image.asset(
                      widget.food.urlimg,
                      height: 80,
                      width: 80,
                      fit: BoxFit
                          .cover, // عشان الصورة تتمدد وتملأ المربع بدون ما تتمط
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FittedBox(
                          alignment:
                              MediaQuery.of(context).size.width <
                                  AppBreakpoints.mobile
                              ? Alignment.centerLeft
                              : Alignment.center,
                          fit: BoxFit.scaleDown,
                          child: Text(
                            widget.food.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        SizedBox(height: 25),
                        Text(
                          'EGP ${widget.food.price}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 34,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6B22),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Add +",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),

                  IconButton(
                    onPressed: () {
                      widget.onRemove();
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(Icons.favorite, color: Colors.black, size: 30),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
