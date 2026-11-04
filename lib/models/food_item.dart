
class FoodItem {
  final String id;

  final String name;

  final double price;

  final String urlimg;

  final double rating;

  final int reviewCount;

  final String description;

  final String category;

  final String categoryId;

  final int calories;

  final int cookingTime;

  final List<String> ingredients;

  bool isFavorite;

  FoodItem({
    required this.id,
    required this.name,
    required this.price,
    required this.urlimg,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.category,
    required this.calories,
    required this.cookingTime,
    required this.ingredients,
    required this.isFavorite, required this.categoryId,
  });
}

List<FoodItem> foodList = [
  FoodItem(
    id: "1",
    name: "Burger",
    price: 120,
    urlimg: "assets/images/cheeseburger.jpg",
    rating: 4.8,
    reviewCount: 248,
    category: "Fast Food",
    categoryId: "fast_food",
    calories: 650,
    cookingTime: 20,
    description:
        "Juicy grilled beef burger served with melted cheddar cheese, crispy lettuce, fresh tomato, onions and our signature burger sauce inside a toasted bun.",
    ingredients: [
      "Beef",
      "Cheese",
      "Tomato",
      "Lettuce",
      "Onion",
      "Burger Bun",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "2",
    name: "Pizza",
    price: 180,
    urlimg: "assets/images/pizza.jpg",
    rating: 4.9,
    reviewCount: 510,
    category: "Italian",
    categoryId: "italian",
    calories: 720,
    cookingTime: 25,
    description:
        "Stone baked Italian pizza topped with mozzarella cheese, pepperoni, tomato sauce and fresh basil.",
    ingredients: [
      "Mozzarella",
      "Pepperoni",
      "Tomato Sauce",
      "Basil",
      "Pizza Dough",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "3",
    name: "Fried Chicken",
    price: 150,
    urlimg: "assets/images/fried_chicken.jpg",
    rating: 4.7,
    reviewCount: 190,
    category: "Fast Food",
    categoryId: "fast_food",
    calories: 810,
    cookingTime: 18,
    description:
        "Golden crispy fried chicken with juicy meat inside and special seasoning.",
    ingredients: [
      "Chicken",
      "Flour",
      "Spices",
      "Garlic",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "4",
    name: "Hot Dog",
    price: 95,
    urlimg: "assets/images/hotdog.jpg",
    rating: 4.4,
    reviewCount: 135,
    category: "Fast Food",
    categoryId: "fast_food",
    calories: 520,
    cookingTime: 10,
    description:
        "Grilled sausage inside a soft bun with ketchup, mustard and crispy onions.",
    ingredients: [
      "Sausage",
      "Hot Dog Bun",
      "Mustard",
      "Ketchup",
      "Onion",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "5",
    name: "French Fries",
    price: 60,
    urlimg: "assets/images/fries.jpg",
    rating: 4.6,
    reviewCount: 420,
    category: "Sides",
    categoryId: "sides",
    calories: 340,
    cookingTime: 8,
    description:
        "Fresh golden french fries with a crispy outside and fluffy inside.",
    ingredients: [
      "Potatoes",
      "Salt",
      "Vegetable Oil",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "6",
    name: "Sandwich",
    price: 85,
    urlimg: "assets/images/sandwich.jpg",
    rating: 4.3,
    reviewCount: 112,
    category: "Snacks",
    categoryId: "snacks",
    calories: 430,
    cookingTime: 12,
    description:
        "Fresh sandwich filled with turkey, cheese, vegetables and homemade sauce.",
    ingredients: [
      "Bread",
      "Turkey",
      "Cheese",
      "Lettuce",
      "Tomato",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "7",
    name: "Pasta",
    price: 140,
    urlimg: "assets/images/pasta.jpg",
    rating: 4.8,
    reviewCount: 205,
    category: "Italian",
    categoryId: "italian",
    calories: 610,
    cookingTime: 22,
    description:
        "Creamy Alfredo pasta with parmesan cheese and grilled chicken pieces.",
    ingredients: [
      "Pasta",
      "Chicken",
      "Cream",
      "Parmesan",
      "Garlic",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "8",
    name: "Salad",
    price: 70,
    urlimg: "assets/images/salad.jpg",
    rating: 4.5,
    reviewCount: 90,
    category: "Healthy",
    categoryId: "healthy",
    calories: 220,
    cookingTime: 7,
    description:
        "Healthy fresh salad made with lettuce, cucumber, tomato, olives and feta cheese.",
    ingredients: [
      "Lettuce",
      "Tomato",
      "Cucumber",
      "Olives",
      "Feta Cheese",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "9",
    name: "Shawarma",
    price: 110,
    urlimg: "assets/images/shawarma.png",
    rating: 4.8,
    reviewCount: 360,
    category: "Middle Eastern",
    categoryId: "middle_eastern",
    calories: 560,
    cookingTime: 15,
    description:
        "Authentic chicken shawarma wrapped with garlic sauce and pickles.",
    ingredients: [
      "Chicken",
      "Garlic Sauce",
      "Pickles",
      "Flat Bread",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "10",
    name: "Sushi",
    price: 250,
    urlimg: "assets/images/sushi.jpg",
    rating: 5.0,
    reviewCount: 142,
    category: "Japanese",
    categoryId: "japanese",
    calories: 430,
    cookingTime: 30,
    description:
        "Fresh sushi rolls prepared with premium salmon, avocado and sticky rice.",
    ingredients: [
      "Rice",
      "Salmon",
      "Seaweed",
      "Avocado",
    ],
    isFavorite: false,
  ),

  FoodItem(
    id: "11",
    name: "Ice Cream",
    price: 50,
    urlimg: "assets/images/ice_cream.png",
    rating: 4.9,
    reviewCount: 275,
    category: "Dessert",
    categoryId: "dessert",
    calories: 280,
    cookingTime: 5,
    description:
        "Creamy vanilla ice cream topped with chocolate syrup and crunchy nuts.",
    ingredients: [
      "Milk",
      "Cream",
      "Vanilla",
      "Chocolate",
      "Nuts",
    ],
    isFavorite: false,
  ),
];

List<FoodItem> favoriteItme = [];