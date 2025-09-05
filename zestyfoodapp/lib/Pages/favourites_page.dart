import 'package:flutter/material.dart';
import 'package:zestyfoodapp/data/meals_data.dart';
import 'package:zestyfoodapp/Pages/meal.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Get all meals for generating realistic data
  final List<Meal> allMeals = MealsData.getAllMeals();

  // Sample favorite restaurants using actual meal data
  List<Map<String, dynamic>> get favoriteRestaurants => [
    {
      'id': 1,
      'name': 'Pizza Hut',
      'cuisine': 'Italian',
      'rating': 4.5,
      'deliveryTime': '25-30 min',
      'image': allMeals.firstWhere((m) => m.restaurant == 'Pizza Hut').imagePath,
      'distance': '1.2 km',
      'offers': '20% OFF',
    },
    {
      'id': 2,
      'name': 'BurgerKing',
      'cuisine': 'American',
      'rating': 4.3,
      'deliveryTime': '20-25 min',
      'image': allMeals.firstWhere((m) => m.restaurant == 'BurgerKing').imagePath,
      'distance': '0.8 km',
      'offers': 'Buy 1 Get 1',
    },
    {
      'id': 3,
      'name': 'Biryani By Kilo',
      'cuisine': 'Indian',
      'rating': 4.7,
      'deliveryTime': '30-35 min',
      'image': allMeals.firstWhere((m) => m.restaurant == 'Biryani By Kilo').imagePath,
      'distance': '2.1 km',
      'offers': '15% OFF',
    },
    {
      'id': 4,
      'name': 'Starbucks',
      'cuisine': 'Cafe',
      'rating': 4.4,
      'deliveryTime': '15-20 min',
      'image': allMeals.firstWhere((m) => m.restaurant == 'Starbucks').imagePath,
      'distance': '0.5 km',
      'offers': 'Free Delivery',
    },
  ];

  List<Map<String, dynamic>> get favoriteDishes => [
    {
      'id': 1,
      'name': 'Pizza',
      'restaurant': 'Pizza Hut',
      'price': 199.99,
      'rating': 4.6,
      'image': allMeals.firstWhere((m) => m.name == 'Pizza').imagePath,
      'description': allMeals.firstWhere((m) => m.name == 'Pizza').description,
      'veg': true,
    },
    {
      'id': 2,
      'name': 'Burger',
      'restaurant': 'BurgerKing',
      'price': 149.99,
      'rating': 4.4,
      'image': allMeals.firstWhere((m) => m.name == 'Burger').imagePath,
      'description': allMeals.firstWhere((m) => m.name == 'Burger').description,
      'veg': false,
    },
    {
      'id': 3,
      'name': 'Chicken 65 Biryani',
      'restaurant': 'Biryani By Kilo',
      'price': 335.00,
      'rating': 4.8,
      'image': allMeals.firstWhere((m) => m.name == 'Chicken 65 Biryani').imagePath,
      'description': allMeals.firstWhere((m) => m.name == 'Chicken 65 Biryani').description,
      'veg': false,
    },
    {
      'id': 4,
      'name': 'Paneer Dum Biryani',
      'restaurant': 'Biryani By Kilo',
      'price': 335.00,
      'rating': 4.5,
      'image': allMeals.firstWhere((m) => m.name == 'Paneer Dum Biryani').imagePath,
      'description': allMeals.firstWhere((m) => m.name == 'Paneer Dum Biryani').description,
      'veg': true,
    },
    {
      'id': 5,
      'name': 'Coffee',
      'restaurant': 'Starbucks',
      'price': 100.00,
      'rating': 4.3,
      'image': allMeals.firstWhere((m) => m.name == 'Coffee').imagePath,
      'description': allMeals.firstWhere((m) => m.name == 'Coffee').description,
      'veg': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _removeFavoriteRestaurant(int id) {
    setState(() {
      // In a real app, you would update your favorites data source
      // For now, we'll just show the snackbar since we're using getters
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Restaurant removed from favorites'),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _removeFavoriteDish(int id) {
    setState(() {
      // In a real app, you would update your favorites data source
      // For now, we'll just show the snackbar since we're using getters
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dish removed from favorites'),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _orderNow(Map<String, dynamic> item, bool isRestaurant) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isRestaurant
              ? 'Opening ${item['name']}...'
              : 'Adding ${item['name']} to cart...',
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildRestaurantsTab() {
    if (favoriteRestaurants.isEmpty) {
      return _buildEmptyState(
        'No favorite restaurants yet',
        'Start exploring and add restaurants to your favorites!',
        Icons.restaurant,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: favoriteRestaurants.length,
      itemBuilder: (context, index) {
        final restaurant = favoriteRestaurants[index];
        return _buildRestaurantCard(restaurant);
      },
    );
  }

  Widget _buildDishesTab() {
    if (favoriteDishes.isEmpty) {
      return _buildEmptyState(
        'No favorite dishes yet',
        'Start ordering and add dishes to your favorites!',
        Icons.fastfood,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: favoriteDishes.length,
      itemBuilder: (context, index) {
        final dish = favoriteDishes[index];
        return _buildDishCard(dish);
      },
    );
  }

  Widget _buildEmptyState(String title, String subtitle, IconData icon) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: const Text('Explore Restaurants'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantCard(Map<String, dynamic> restaurant) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  color: Colors.grey.shade200,
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  child: Image.asset(
                    restaurant['image'],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 150,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: double.infinity,
                      height: 150,
                      color: Colors.grey.shade200,
                      child: Icon(
                        Icons.restaurant,
                        color: Colors.grey.shade400,
                        size: 50,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    restaurant['offers'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () => _removeFavoriteRestaurant(restaurant['id']),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        restaurant['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: Colors.white, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '${restaurant['rating']}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  restaurant['cuisine'],
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      restaurant['deliveryTime'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      restaurant['distance'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _orderNow(restaurant, true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Order Now'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDishCard(Map<String, dynamic> dish) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade200,
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      dish['image'],
                      fit: BoxFit.cover,
                      width: 80,
                      height: 80,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey.shade200,
                        child: Icon(
                          Icons.fastfood,
                          color: Colors.grey.shade400,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    left: 4,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: dish['veg'] ? Colors.green : Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        dish['veg'] ? Icons.circle : Icons.change_history,
                        color: Colors.white,
                        size: 8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          dish['name'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _removeFavoriteDish(dish['id']),
                        child: const Icon(
                          Icons.favorite,
                          color: Colors.red,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dish['restaurant'],
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dish['description'],
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '₹${dish['price']}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 14,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${dish['rating']}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () => _orderNow(dish, false),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                        child: const Text('Add'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Favorites',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          tabs: [
            Tab(
              icon: const Icon(Icons.restaurant),
              text: 'Restaurants (${favoriteRestaurants.length})',
            ),
            Tab(
              icon: const Icon(Icons.fastfood),
              text: 'Dishes (${favoriteDishes.length})',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildRestaurantsTab(), _buildDishesTab()],
      ),
    );
  }
}