// Create this file: lib/data/meals_data.dart
import 'package:zestyfoodapp/Pages/meal.dart';

class MealsData {
  static List<Meal> getAllMeals() {
    return [
      Meal(
        id: 'm1',
        name: 'Burger',
        imagePath: 'assets/images/burger.png',
        description: 'A delicious meal made with the freshest ingredients.',
        price: 149.99,
        restaurant: 'BurgerKing',
      ),
      Meal(
        id: 'm2',
        name: 'Pizza',
        imagePath: 'assets/images/pizza.png',
        description: 'Cheesy and tasty pizza to fulfill your hunger.',
        price: 199.99,
        restaurant: 'Pizza Hut',
      ),
      Meal(
        id: 'm3',
        name: 'Pasta',
        imagePath: 'assets/images/pasta.png',
        description: 'Italian-style pasta loaded with flavors.',
        price: 129.99,
        restaurant: 'Pizza Hut',
      ),
      Meal(
        id: 'm4',
        name: 'Chai',
        imagePath: 'assets/images/chai.png',
        description: 'Hot and tasty.',
        price: 50.00,
        restaurant: 'Tea Post',
      ),
      Meal(
        id: 'm5',
        name: 'Cake',
        imagePath: 'assets/images/cake.png',
        description: 'Sweet flavours and taste.',
        price: 220.00,
        restaurant: 'Starbucks',
      ),
      Meal(
        id: 'm6',
        name: 'Coffee',
        imagePath: 'assets/images/coffee.png',
        description: 'Tasty and savoury',
        price: 100.00,
        restaurant: 'Starbucks',
      ),
      Meal(
        id: 'm7',
        name: 'Fried Chicken',
        imagePath: 'assets/images/friedchicken.png',
        description: 'Crispy and savoury.',
        price: 150.00,
        restaurant: 'KFC',
      ),
      Meal(
        id: 'm8',
        name: 'French Fries',
        imagePath: 'assets/images/fries.png',
        description: 'Deep in flavour and delicious.',
        price: 99.99,
        restaurant: 'McDonalds',
      ),
      Meal(
        id: 'm9',
        name: 'Icecream',
        imagePath: 'assets/images/icecream.png',
        description: 'Yummy and tasty',
        price: 79.99,
        restaurant: 'McDonalds',
      ),
      Meal(
        id: 'm10',
        name: 'Omelette',
        imagePath: 'assets/images/omelette.png',
        description: 'Great taste',
        price: 149.99,
        restaurant: 'Tea Post',
      ),
      Meal(
        id: 'm11',
        name: 'Sandwich',
        imagePath: 'assets/images/sandwhich.png',
        description: 'Crispy and layered in delicacy.',
        price: 99.99,
        restaurant: 'BurgerKing',
      ),
      Meal(
        id: 'm12',
        name: 'Chicken 65 Biryani',
        imagePath: 'assets/images/chicken65.png',
        description: 'Spicy, tangy 65 chicken pieces with Basmati rice',
        price: 335.00,
        restaurant: 'Biryani By Kilo',
      ),
      Meal(
        id: 'm13',
        name: 'Paneer Dum Biryani',
        imagePath: 'assets/images/paneerbiryani.png',
        description:
            'Paneer cubes marinated in spices with preminium Dawaat basmati rice',
        price: 335.00,
        restaurant: 'Biryani By Kilo',
      ),
      Meal(
        id: 'm14',
        name: 'Sindhi Chicken Biryani',
        imagePath: 'assets/images/SindhiChickenBiryani.png',
        description: 'Hot lemon flavoured chicken with basmati rice ',
        price: 400.00,
        restaurant: 'Biryani By Kilo',
      ),
      Meal(
        id: 'm15',
        name: 'Veg Hyderabadi Dum Biryani',
        imagePath: 'assets/images/vegbiryani.png',
        description: 'Fresh mix of vegetables layered with basmati rice',
        price: 299.99,
        restaurant: 'Biryani By Kilo',
      ),
    ];
  }

  // Filter meals by category
  static List<Meal> getMealsByCategory(String category) {
    final allMeals = getAllMeals();
    if (category == "All" || category.isEmpty) {
      return allMeals;
    }
    return allMeals
        .where(
          (meal) => meal.name.toLowerCase().contains(category.toLowerCase()),
        )
        .toList();
  }

  // Filter meals by restaurant
  static List<Meal> getMealsByRestaurant(String restaurant) {
    final allMeals = getAllMeals();
    if (restaurant.isEmpty) {
      return allMeals;
    }
    return allMeals
        .where(
          (meal) => meal.restaurant.toLowerCase() == restaurant.toLowerCase(),
        )
        .toList();
  }

  // Search meals
  static List<Meal> searchMeals(String query) {
    final allMeals = getAllMeals();
    if (query.isEmpty) {
      return allMeals;
    }

    return allMeals.where((meal) {
      return meal.name.toLowerCase().contains(query.toLowerCase()) ||
          meal.restaurant.toLowerCase().contains(query.toLowerCase()) ||
          meal.description.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Get restaurants list
  static List<String> getRestaurants() {
    final allMeals = getAllMeals();
    return allMeals.map((meal) => meal.restaurant).toSet().toList();
  }

  // Get categories list (based on meal names)
  static List<String> getCategories() {
    return [
      "All",
      "Burger",
      "Pizza",
      "Fried Chicken",
      "French Fries",
      "Pasta",
      "Chai",
      "Coffee",
      "Biryani",
      "Cake",
      "Ice Cream",
      "Sandwich",
      "Chinese",
      "South Indian",
      "North Indian",
      "Desserts",
      "Beverages",
      "Snacks",
    ];
  }
}
