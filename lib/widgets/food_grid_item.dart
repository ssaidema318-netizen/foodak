import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/breakpoints.dart';
import 'package:food_delivery/models/food_item.dart';

class FoodGridItem extends StatefulWidget {
  const FoodGridItem({super.key, required this.foodItem});
  final FoodItem foodItem;
  

  @override
  State<FoodGridItem> createState() => _FoodGridItemState();
}

class _FoodGridItemState extends State<FoodGridItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(30),
      ),

      child: Padding(
        padding: EdgeInsets.all(10),
        child: LayoutBuilder(
          builder: (context, constraints) => Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Hero(
                  tag: widget.foodItem.name,
                  child: Image.asset(
                    widget.foodItem.urlimg,
                    height: constraints.maxHeight * 0.55,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: (constraints.maxHeight) * 0.0001),
              Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        widget.foodItem.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          // height: ,
                        ),
                      ),
                    ),
                  ),

                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      widget.foodItem.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border_rounded,
                      size:
                          MediaQuery.of(context).size.width <
                              AppBreakpoints.mobile
                          ? 24
                          : 32,
                      color: widget.foodItem.isFavorite
                          ? Colors.red
                          : Colors.grey.shade600,
                    ),
                    onPressed: () {
                      setState(() {
                        widget.foodItem.isFavorite =
                            !widget.foodItem.isFavorite;
                        if (widget.foodItem.isFavorite) {
                          favoriteItme.add(widget.foodItem);
                        } else {
                          favoriteItme.remove(widget.foodItem);
                        }
                      });
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  Flexible(
                    child: Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB039),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      "${widget.foodItem.rating}",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      "EGP ${widget.foodItem.price}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Colors.black87,
                      ),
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
                      child: Text(
                        "Add +",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
