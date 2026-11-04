import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_item.dart';
import 'package:food_delivery/widgets/general_button.dart';

class FoodTopBanner extends StatefulWidget {
  const FoodTopBanner({super.key, required this.foodItem});
  final FoodItem foodItem;

  @override
  State<FoodTopBanner> createState() => _FoodTopBannerState();
}

class _FoodTopBannerState extends State<FoodTopBanner> {
  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

    return Container(
      height: 500,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(60),
              bottomRight: Radius.circular(60),
            ),
            child: Hero(
              tag: widget.foodItem.name,
              child: Image.asset(
                widget.foodItem.urlimg,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black54, Colors.transparent],
                ),
              ),
            ),
          ),

          Positioned(
            top: 20,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GeneralButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.chevron_left, size: 30),
                ),
                GeneralButton(
                  onPressed: () {
                    setState(() {
                      widget.foodItem.isFavorite = !widget.foodItem.isFavorite;

                      if (widget.foodItem.isFavorite) {
                        favoriteItme.add(widget.foodItem);
                      } else {
                        favoriteItme.remove(widget.foodItem);
                      }
                    });
                  },
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(
                        scale: animation,
                        child: FadeTransition(opacity: animation, child: child),
                      );
                    },
                    child: Icon(
                      widget.foodItem.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      key: ValueKey(widget.foodItem.isFavorite),
                      color: widget.foodItem.isFavorite
                          ? Colors.red
                          : Colors.white,
                      size: 35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
