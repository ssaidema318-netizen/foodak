import 'package:flutter/material.dart';
import 'package:food_delivery/pages/food_details/page/food_detalis_page.dart';
import 'package:food_delivery/widgets/favorite_item.dart';
import 'package:food_delivery/models/food_item.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key, required this.browseFood});

  final VoidCallback browseFood;

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: favoriteItme.isEmpty
          ? Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: size.width / 2.0,
                      height: size.height / 4.0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        "assets/images/not_favorite.png",
                        fit: BoxFit.contain,
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "No Favorites Yet",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Save your favorite meals by tapping\n"
                      "the ❤️ icon on any dish.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 35),

                    SizedBox(
                      width: 220,
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: widget.browseFood,
                        icon: const Icon(Icons.restaurant_menu_rounded),
                        label: const Text(
                          "Browse Foods",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B22),
                          foregroundColor: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              itemCount: favoriteItme.length,
              separatorBuilder: (_, __) =>
                  SizedBox(height: size.height * 0.0001),
              itemBuilder: (context, index) {
                return FavoriteItem(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            FoodDetalisPage(foodItem: favoriteItme[index]),
                      ),
                    ).then(((value) => setState(() {})));
                  },
                  food: favoriteItme[index],
                  onRemove: () {
                    setState(() {
                      favoriteItme[index].isFavorite = false;
                      favoriteItme.removeAt(index);
                    });
                  },
                );
              },
            ),
    );
  }
}
