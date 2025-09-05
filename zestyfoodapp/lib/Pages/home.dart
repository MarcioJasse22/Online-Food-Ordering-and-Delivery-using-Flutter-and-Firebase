import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:zestyfoodapp/Pages/meal.dart';
import 'package:zestyfoodapp/Pages/cart_page.dart' show CartPage;
import 'package:zestyfoodapp/Pages/cart_provider.dart';
import 'package:zestyfoodapp/Pages/meal_details_page.dart';
import 'package:zestyfoodapp/Pages/orders_page.dart';
import 'package:zestyfoodapp/Pages/profile_page.dart';
import 'package:zestyfoodapp/Pages/search_page.dart';
import 'package:zestyfoodapp/Pages/user_session.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

final TextEditingController _searchController = TextEditingController();

class _HomeState extends State<Home> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  String selectedRestaurant = '';
  String searchQuery = "";
  String selectedCategory = "";
  String selectedSort = "popularity";
  List<String> selectedFilters = [];
  bool showAllCategories = false;

  String get userName => UserSession().userName ?? "Guest User";
  late ScrollController _categoryScrollController;
  late AnimationController _hintAnimationController;
  late Animation<double> _fadeAnimation;
  int _currentHintIndex = 0;
  late AnimationController _bannerAnimationController;
  late Animation<double> _bannerFadeAnimation;
  int _currentBannerIndex = 0;
  late PageController _categoryPageController;
  late PageController _popularDishesPageController;
  int _currentCategoryPage = 0;
  int _currentPopularDishPage = 0;

  final List<String> _searchHints = [
    "Search for Pizza...",
    "Try Burger today...",
    "Craving for Biryani?",
    "Find your favorite Chai...",
    "Looking for Pasta?",
    "Discover Fried Chicken...",
    "Explore Sandwiches...",
    "Craving Donuts?",
  ];

  final List<Map<String, String>> allCategories = [
    {"name": "All", "image": "assets/images/all.png"},
    {"name": "Burger", "image": "assets/images/burger.png"},
    {"name": "Pizza", "image": "assets/images/pizza.png"},
    {"name": "Fried Chicken", "image": "assets/images/friedchicken.png"},
    {"name": "French Fries", "image": "assets/images/fries.png"},
    {"name": "Pasta", "image": "assets/images/pasta.png"},
    {"name": "Chai", "image": "assets/images/chai.png"},
    {"name": "Coffee", "image": "assets/images/coffee.png"},
    {"name": "Biryani", "image": "assets/images/chicken65.png"},
    {"name": "Cake", "image": "assets/images/cake.png"},
    {"name": "Ice Cream", "image": "assets/images/icecream.png"},
    {"name": "Sandwich", "image": "assets/images/sandwhich.png"},
    {"name": "Chinese", "image": "assets/images/chinese.png"},
    {"name": "South Indian", "image": "assets/images/southindia.png"},
    {"name": "North Indian", "image": "assets/images/northindia.png"},
    {"name": "Desserts", "image": "assets/images/desserts.png"},
    {"name": "Beverages", "image": "assets/images/beverages.png"},
    {"name": "Snacks", "image": "assets/images/snacks.png"},
    {"name": "Donuts", "image": "assets/images/donut.png"},
    {"name": "Tacos", "image": "assets/images/tacos.png"},
  ];

  final List<Map<String, String>> sortOptions = [
    {"key": "popularity", "label": "Popularity"},
    {"key": "rating", "label": "Rating"},
    {"key": "delivery_time", "label": "Delivery Time"},
    {"key": "cost_low_high", "label": "Cost: Low to High"},
    {"key": "cost_high_low", "label": "Cost: High to Low"},
  ];

  final List<Map<String, String>> filterOptions = [
    {"key": "pure_veg", "label": "Pure Veg"},
    {"key": "fast_delivery", "label": "Fast Delivery"},
    {"key": "great_offers", "label": "Great Offers"},
    {"key": "rating_4_plus", "label": "Rating 4.0+"},
    {"key": "new_arrivals", "label": "New on Zesty"},
  ];

  final List<Map<String, String>> _bannerData = [
    {
      "image": "assets/images/pizza.png",
      "title": "Delicious Pizza",
      "subtitle": "Hot & Fresh from the oven!",
    },
    {
      "image": "assets/images/burger.png",
      "title": "Juicy Burgers",
      "subtitle": "Satisfy your cravings!",
    },
    {
      "image": "assets/images/friedchicken.png",
      "title": "Crispy Chicken",
      "subtitle": "Finger-licking good!",
    },
    {
      "image": "assets/images/chicken65.png",
      "title": "Aromatic Biryani",
      "subtitle": "Authentic flavors await!",
    },
    {
      "image": "assets/images/pasta.png",
      "title": "Italian Pasta",
      "subtitle": "Al dente perfection!",
    },
    {
      "image": "assets/images/donut.png",
      "title": "Sweet Donuts",
      "subtitle": "Indulge in sweetness!",
    },
  ];

  @override
  void initState() {
    super.initState();
    _categoryScrollController = ScrollController();
    _categoryPageController = PageController(viewportFraction: 0.25);
    _popularDishesPageController = PageController(viewportFraction: 0.4);

    _hintAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _hintAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _bannerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _bannerFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bannerAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _startHintAnimation();
    _startBannerAnimation();
    _startCategorySlider();
    _startPopularDishesSlider();
  }

  @override
  void dispose() {
    _categoryScrollController.dispose();
    _categoryPageController.dispose();
    _popularDishesPageController.dispose();
    _hintAnimationController.dispose();
    _bannerAnimationController.dispose();
    super.dispose();
  }

  void _startHintAnimation() {
    _hintAnimationController.forward();

    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        _hintAnimationController.reverse().then((_) {
          if (mounted) {
            setState(() {
              _currentHintIndex = (_currentHintIndex + 1) % _searchHints.length;
            });
            _hintAnimationController.forward();
          }
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _startBannerAnimation() {
    _bannerAnimationController.forward();

    Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted) {
        _bannerAnimationController.reverse().then((_) {
          if (mounted) {
            setState(() {
              _currentBannerIndex =
                  (_currentBannerIndex + 1) % _bannerData.length;
            });
            _bannerAnimationController.forward();
          }
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _startCategorySlider() {
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        setState(() {
          _currentCategoryPage = (_currentCategoryPage + 1) % allCategories.length;
          _categoryPageController.animateToPage(
            _currentCategoryPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _startPopularDishesSlider() {
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        setState(() {
          _currentPopularDishPage = (_currentPopularDishPage + 1) % meals.length;
          _popularDishesPageController.animateToPage(
            _currentPopularDishPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index == 0) {
        _resetSelections();
      }
    });
  }

  void _resetSelections() {
    setState(() {
      selectedRestaurant = '';
      selectedCategory = '';
      searchQuery = '';
      selectedSort = "popularity";
      selectedFilters.clear();
      showAllCategories = false;
      _searchController.clear();
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return "Good Morning!";
    } else if (hour < 17) {
      return "Good Afternoon!";
    } else if (hour < 21) {
      return "Good Evening!";
    } else {
      return "Good Night!";
    }
  }

  void _navigateToProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfilePage(
          userName: UserSession().userName ?? "Guest User",
          userEmail: UserSession().userEmail ?? "guest@example.com",
        ),
      ),
    );
  }

  void _handleVoiceSearch() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Voice Search'),
          content: const Text(
            'Voice search functionality will be implemented here.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showAllCategories() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'All Categories',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemCount: allCategories.length,
                itemBuilder: (context, index) {
                  final category = allCategories[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category['name']!;
                        selectedRestaurant = '';
                        _searchController.clear();
                        searchQuery = '';
                      });
                      Navigator.pop(context);
                    },
                    child: Column(
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.orange.shade100),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              category['image']!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(Icons.fastfood, color: Colors.orange),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          category['name']!,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Filter & Sort',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          selectedSort = "popularity";
                          selectedFilters.clear();
                        });
                        setModalState(() {});
                      },
                      child: const Text('Clear All'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Sort By',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...sortOptions.map(
                              (option) => RadioListTile<String>(
                                title: Text(option['label']!),
                                value: option['key']!,
                                groupValue: selectedSort,
                                onChanged: (value) {
                                  setModalState(() {
                                    selectedSort = value!;
                                  });
                                },
                                activeColor: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 30),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Filters',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...filterOptions.map(
                              (option) => CheckboxListTile(
                                title: Text(option['label']!),
                                value: selectedFilters.contains(option['key']),
                                onChanged: (bool? value) {
                                  setModalState(() {
                                    if (value == true) {
                                      selectedFilters.add(option['key']!);
                                    } else {
                                      selectedFilters.remove(option['key']!);
                                    }
                                  });
                                },
                                activeColor: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {});
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Apply Filters',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildRestaurantCard(String name, String assetPath, String subtitle) {
    final bool isSelected = selectedRestaurant == name;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (selectedRestaurant == name) {
            selectedRestaurant = '';
          } else {
            selectedRestaurant = name;
            _searchController.clear();
            searchQuery = '';
            selectedCategory = '';
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        assetPath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey.shade200,
                          child: Icon(
                            Icons.restaurant,
                            color: Colors.grey.shade400,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.grey.shade500,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "2.5 km • 25-30 min",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              "4.2",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 2),
                            Icon(Icons.star, color: Colors.white, size: 12),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ),
                ],
              ),
              if (isSelected) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildRestaurantFeature(
                            Icons.delivery_dining,
                            "30-35 min",
                            "Delivery",
                          ),
                          _buildRestaurantFeature(Icons.star, "4.2", "Rating"),
                          _buildRestaurantFeature(
                            Icons.local_offer,
                            "50% OFF",
                            "Offer",
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: Colors.orange.shade200,
                                ),
                              ),
                              child: const Text(
                                "View Menu",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                "Order Now",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRestaurantFeature(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget buildCategoryItem(String name, String imagePath) {
    final bool isSelected = selectedCategory == name;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (selectedCategory == name) {
            selectedCategory = '';
          } else {
            selectedCategory = name;
            selectedRestaurant = '';
            _searchController.clear();
            searchQuery = '';
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12.0),
        width: 80, // Slightly wider to accommodate longer text
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.orange.shade200
                    : Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? Colors.orange : Colors.orange.shade100,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.fastfood, color: Colors.orange, size: 30),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              height: 34, // Slightly taller to accommodate two lines
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: name.length > 12 ? 9.5 : 10.5, // Adjusted font sizes for better fit
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? Colors.orange.shade800 : Colors.black,
                  height: 1.2, // Slightly more line height for better readability
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMealCard(Meal meal) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MealDetailsPage(meal: meal)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 15.0),
        width: 160,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                meal.imagePath,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 100,
                  color: Colors.grey.shade200,
                  child: Icon(
                    Icons.fastfood,
                    color: Colors.grey.shade400,
                    size: 40,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meal.name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          meal.restaurant,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            "₹${meal.price.toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Provider.of<CartProvider>(
                              context,
                              listen: false,
                            ).addItem(meal);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${meal.name} added to cart!'),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              "ADD",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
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
          ],
        ),
      ),
    );
  }

  Widget buildHomePageContent() {
    List<Meal> filteredMeals = [];

    if (selectedRestaurant.isNotEmpty) {
      filteredMeals = meals
          .where(
            (meal) =>
                meal.restaurant.toLowerCase() ==
                selectedRestaurant.toLowerCase(),
          )
          .toList();
    } else if (selectedCategory.isNotEmpty && selectedCategory != "All") {
      filteredMeals = meals
          .where(
            (meal) => meal.name.toLowerCase().contains(
              selectedCategory.toLowerCase(),
            ),
          )
          .toList();
    }

    if (filteredMeals.isNotEmpty) {
      switch (selectedSort) {
        case "cost_low_high":
          filteredMeals.sort((a, b) => a.price.compareTo(b.price));
          break;
        case "cost_high_low":
          filteredMeals.sort((a, b) => b.price.compareTo(a.price));
          break;
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 80.0), // Add bottom padding to avoid bottom navigation bar
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.orange.shade50, Colors.orange.shade100],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getGreeting(),
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const Text(
                          "What would you like to eat?",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: _navigateToProfile,
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.orange.shade100,
                            child: Icon(
                              Icons.person,
                              color: Colors.orange.shade700,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            userName,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                AnimatedBuilder(
                  animation: _bannerFadeAnimation,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _bannerFadeAnimation.value,
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Colors.orange.shade400,
                              Colors.orange.shade600,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.3),
                              spreadRadius: 2,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      _bannerData[_currentBannerIndex]['title']!,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _bannerData[_currentBannerIndex]['subtitle']!,
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        "Order Now",
                                        style: TextStyle(
                                          color: Colors.orange.shade700,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  height: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      _bannerData[_currentBannerIndex]['image']!,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: AnimatedBuilder(
                    animation: _fadeAnimation,
                    builder: (context, child) {
                      return TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                            selectedRestaurant = '';
                            selectedCategory = '';
                          });
                        },
                        decoration: InputDecoration(
                          hintText: _searchHints[_currentHintIndex],
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500.withOpacity(
                              _fadeAnimation.value,
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.grey.shade500,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: _handleVoiceSearch,
                            child: Container(
                              margin: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.mic,
                                color: Colors.orange.shade700,
                                size: 20,
                              ),
                            ),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(16),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          if (selectedRestaurant.isNotEmpty ||
              selectedCategory.isNotEmpty ||
              searchQuery.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _resetSelections,
                      icon: const Icon(
                        Icons.home,
                        color: Colors.white,
                        size: 18,
                      ),
                      label: const Text(
                        "Back to Home",
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _showFilterOptions,
                    icon: const Icon(
                      Icons.tune,
                      color: Colors.orange,
                      size: 18,
                    ),
                    label: Text(
                      "Filter",
                      style: TextStyle(color: Colors.orange),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.orange),
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (selectedFilters.isNotEmpty || selectedSort != "popularity")
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 8,
                  children: [
                    if (selectedSort != "popularity")
                      Chip(
                        label: Text(
                          sortOptions.firstWhere(
                            (option) => option['key'] == selectedSort,
                          )['label']!,
                        ),
                        deleteIcon: const Icon(Icons.close, size: 16),
                        onDeleted: () {
                          setState(() {
                            selectedSort = "popularity";
                          });
                        },
                        backgroundColor: Colors.orange.shade100,
                        labelStyle: TextStyle(color: Colors.orange.shade800),
                      ),
                    ...selectedFilters.map(
                      (filter) => Chip(
                        label: Text(
                          filterOptions.firstWhere(
                            (option) => option['key'] == filter,
                          )['label']!,
                        ),
                        deleteIcon: const Icon(Icons.close, size: 16),
                        onDeleted: () {
                          setState(() {
                            selectedFilters.remove(filter);
                          });
                        },
                        backgroundColor: Colors.orange.shade100,
                        labelStyle: TextStyle(color: Colors.orange.shade800),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Categories",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: _showAllCategories,
                      child: Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.orange.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  height: 150, // Increased height to accommodate the category items and spacing
                  padding: const EdgeInsets.only(bottom: 20, top: 10), // Added top padding
                  child: PageView.builder(
                    controller: _categoryPageController,
                    itemCount: allCategories.length,
                    itemBuilder: (context, index) {
                      final category = allCategories[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        margin: const EdgeInsets.only(bottom: 10), // Add margin at the bottom
                        child: buildCategoryItem(
                          category['name']!,
                          category['image']!,
                        ),
                      );
                    },
                    onPageChanged: (index) {
                      setState(() {
                        _currentCategoryPage = index;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (searchQuery.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Search Results',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: _showFilterOptions,
                            icon: Icon(Icons.tune, color: Colors.orange),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: meals
                              .where(
                                (meal) => meal.name.toLowerCase().contains(
                                  searchQuery.toLowerCase(),
                                ),
                              )
                              .map((meal) => buildMealCard(meal))
                              .toList(),
                        ),
                      ),
                    ],
                  )
                else if (selectedCategory.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            selectedCategory == "All"
                                ? 'All Items'
                                : '$selectedCategory Items',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: _showFilterOptions,
                            icon: Icon(Icons.tune, color: Colors.orange),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      filteredMeals.isNotEmpty || selectedCategory == "All"
                          ? SizedBox(
                              height: 200,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children:
                                    (selectedCategory == "All"
                                            ? meals
                                            : filteredMeals)
                                        .map((meal) => buildMealCard(meal))
                                        .toList(),
                              ),
                            )
                          : Container(
                              height: 100,
                              alignment: Alignment.center,
                              child: Text(
                                'No $selectedCategory items available',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ),
                    ],
                  )
                else if (selectedRestaurant.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$selectedRestaurant Menu',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: _showFilterOptions,
                            icon: Icon(Icons.tune, color: Colors.orange),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: filteredMeals
                              .map((meal) => buildMealCard(meal))
                              .toList(),
                        ),
                      ),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Restaurants Near You",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      buildRestaurantCard(
                        'BurgerKing',
                        "assets/images/burgerking.png",
                        "Burgers, American, Fast Food",
                      ),
                      buildRestaurantCard(
                        'Pizza Hut',
                        "assets/images/pizzahut.png",
                        "Pizza, Italian, Fast Food",
                      ),
                      buildRestaurantCard(
                        'KFC',
                        "assets/images/kfc1.png",
                        "Chicken, Fried, Fast Food",
                      ),
                      buildRestaurantCard(
                        'McDonalds',
                        "assets/images/mcdonalds.png",
                        "Burgers, American, Fast Food",
                      ),
                      buildRestaurantCard(
                        'Starbucks',
                        "assets/images/starbucks.png",
                        "Coffee, Beverages, Cafe",
                      ),
                      buildRestaurantCard(
                        'Tea Post',
                        "assets/images/teapost.png",
                        "Tea, Indian, Beverages",
                      ),
                      buildRestaurantCard(
                        'Biryani By Kilo',
                        "assets/images/biryaanibykillo.png",
                        "Biryani, Indian, Rice",
                      ),
                      buildRestaurantCard(
                        'Domino\'s',
                        "assets/images/dominos.png",
                        "Pizza, Italian, Fast Food",
                      ),
                      buildRestaurantCard(
                        'Subway',
                        "assets/images/subway.png",
                        "Sandwiches, Healthy, Fast Food",
                      ),
                      buildRestaurantCard(
                        'Dunkin\' Donuts',
                        "assets/images/Dunkin Donuts.png",
                        "Donuts, Coffee, Desserts",
                      ),
                      buildRestaurantCard(
                        'Taco Bell',
                        "assets/images/tacobell.png",
                        "Mexican, Fast Food, Tacos",
                      ),
                      buildRestaurantCard(
                        'Papa John\'s',
                        "assets/images/papajohns.png",
                        "Pizza, Italian, Fast Food",
                      ),
                      buildRestaurantCard(
                        'Cafe Coffee Day',
                        "assets/images/ccd.png",
                        "Coffee, Cafe, Beverages",
                      ),
                      buildRestaurantCard(
                        'Barbeque Nation',
                        "assets/images/bbqnation.png",
                        "BBQ, Grill, Buffet",
                      ),
                      buildRestaurantCard(
                        'Haldiram\'s',
                        "assets/images/haldirams.png",
                        "Indian, Sweets, Snacks",
                      ),
                      buildRestaurantCard(
                        'Baskin Robbins',
                        "assets/images/baskinrobbins.png",
                        "Ice Cream, Desserts",
                      ),
                      buildRestaurantCard(
                        'Mainland China',
                        "assets/images/mainlandchina.png",
                        "Chinese, Asian, Fine Dining",
                      ),
                      buildRestaurantCard(
                        'Saravana Bhavan',
                        "assets/images/saravanabhavan.png",
                        "South Indian, Vegetarian",
                      ),
                      buildRestaurantCard(
                        'Wendy\'s',
                        "assets/images/wendys.png",
                        "Burgers, American, Fast Food",
                      ),
                      buildRestaurantCard(
                        'Chaayos',
                        "assets/images/chaayos.png",
                        "Chai, Cafe, Indian",
                      ),
                      buildRestaurantCard(
                        'Spice Villa',
                        "assets/images/spice villa.png",
                        "Indian, North Indian, Curry",
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Popular Dishes",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCategory = "All";
                              });
                            },
                            child: Text(
                              "View All",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.orange.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: PageView.builder(
                          controller: _popularDishesPageController,
                          itemCount: meals.length,
                          itemBuilder: (context, index) {
                            return buildMealCard(meals[index]);
                          },
                          onPageChanged: (index) {
                            setState(() {
                              _currentPopularDishPage = index;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      buildHomePageContent(),
      SearchPage(meals: meals, allCategories: allCategories),
      const OrdersPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Zesty Foods',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        elevation: 0,
        actions: [
          Consumer<CartProvider>(
            builder: (_, cart, __) => Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartPage()),
                    );
                  },
                ),
                if (cart.itemCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text(
                        '${cart.itemCount}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

List<Meal> meals = [
  Meal(
    id: 'm0',
    name: 'Burger',
    imagePath: 'assets/images/letticeburger.jpg',
    description: 'Burger with green lettice and tomatoes.',
    price: 155.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Vegetarian (lettuce, tomatoes)
  ),
  Meal(
    id: 'm1',
    name: 'PotatoBurger',
    imagePath: 'assets/images/burger.png',
    description: 'A delicious meal made with the freshest ingredients.',
    price: 149.99,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Vegetarian (potato-based)
  ),
  Meal(
    id: 'm2',
    name: 'Pizza',
    imagePath: 'assets/images/pizza.png',
    description: 'Cheesy and tasty pizza to fulfill your hunger.',
    price: 199.99,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Assumed vegetarian (cheese pizza)
  ),
  Meal(
    id: 'm3',
    name: 'Pasta',
    imagePath: 'assets/images/pasta.png',
    description: 'Italian-style pasta loaded with flavors.',
    price: 129.99,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Assumed vegetarian (no meat specified)
  ),
  Meal(
    id: 'm4',
    name: 'Chai',
    imagePath: 'assets/images/chai.png',
    description: 'Hot and tasty.',
    price: 50.00,
    restaurant: 'Tea Post',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm5',
    name: 'Cake',
    imagePath: 'assets/images/cake.png',
    description: 'Sweet flavours and taste.',
    price: 220.00,
    restaurant: 'Starbucks',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm6',
    name: 'Coffee',
    imagePath: 'assets/images/coffee.png',
    description: 'Tasty and savoury',
    price: 100.00,
    restaurant: 'Starbucks',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm7',
    name: 'Fried Chicken',
    imagePath: 'assets/images/friedchicken.png',
    description: 'Crispy and savoury.',
    price: 150.00,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm8',
    name: 'French Fries',
    imagePath: 'assets/images/fries.png',
    description: 'Deep in flavour and delicious.',
    price: 99.99,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm9',
    name: 'Ice Cream',
    imagePath: 'assets/images/icecream.png',
    description: 'Yummy and tasty',
    price: 79.99,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm10',
    name: 'Omelette',
    imagePath: 'assets/images/omelette.png',
    description: 'Great taste',
    price: 149.99,
    restaurant: 'Tea Post',
    isEcoFriendly: false, // Eggs (higher impact than plant-based)
  ),
  Meal(
    id: 'm11',
    name: 'Sandwich',
    imagePath: 'assets/images/sandwhich.png',
    description: 'Crispy and layered in delicacy.',
    price: 99.99,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Assumed vegetarian (no meat specified)
  ),
  Meal(
    id: 'm12',
    name: 'Chicken 65 Biryani',
    imagePath: 'assets/images/chicken65.png',
    description: 'Spicy, tangy 65 chicken pieces with Basmati rice',
    price: 335.00,
    restaurant: 'Biryani By Kilo',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm13',
    name: 'Paneer Dum Biryani',
    imagePath: 'assets/images/paneerbiryani.png',
    description: 'Paneer cubes marinated in spices with premium Daawat basmati rice',
    price: 335.00,
    restaurant: 'Biryani By Kilo',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm14',
    name: 'Sindhi Chicken Biryani',
    imagePath: 'assets/images/SindhiChickenBiryani.png',
    description: 'Hot lemon flavoured chicken with basmati rice',
    price: 400.00,
    restaurant: 'Biryani By Kilo',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm15',
    name: 'Veg Hyderabadi Dum Biryani',
    imagePath: 'assets/images/vegbiryani.png',
    description: 'Fresh mix of vegetables layered with basmati rice',
    price: 299.99,
    restaurant: 'Biryani By Kilo',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm16',
    name: 'Margherita Pizza',
    imagePath: 'assets/images/pizza4.png',
    description: 'Classic pizza with fresh tomatoes and mozzarella.',
    price: 249.99,
    restaurant: 'Domino\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm17',
    name: 'Veggie Supreme Pizza',
    imagePath: 'assets/images/pizza3.png',
    description: 'Loaded with fresh vegetables and cheese.',
    price: 299.99,
    restaurant: 'Domino\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm18',
    name: 'Turkey Sub',
    imagePath: 'assets/images/turkeysub.png',
    description: 'Fresh turkey with veggies and sauce in a sub.',
    price: 179.99,
    restaurant: 'Subway',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm19',
    name: 'Veggie Delite',
    imagePath: 'assets/images/veggiedelite.png',
    description: 'Healthy mix of fresh vegetables in a sub.',
    price: 149.99,
    restaurant: 'Subway',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm20',
    name: 'Glazed Donut',
    imagePath: 'assets/images/donut.png',
    description: 'Sweet and soft glazed donut.',
    price: 69.99,
    restaurant: 'Dunkin\' Donuts',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm21',
    name: 'Boston Cream Donut',
    imagePath: 'assets/images/bostoncream.png',
    description: 'Cream-filled donut with chocolate glaze.',
    price: 89.99,
    restaurant: 'Dunkin\' Donuts',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm22',
    name: 'Butter Chicken',
    imagePath: 'assets/images/butterchicken.png',
    description: 'Creamy tomato-based chicken curry.',
    price: 249.99,
    restaurant: 'Spice Villa',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm23',
    name: 'Paneer Tikka',
    imagePath: 'assets/images/paneertikka.png',
    description: 'Grilled paneer with spices and veggies.',
    price: 199.99,
    restaurant: 'Spice Villa',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm24',
    name: 'Taco',
    imagePath: 'assets/images/taco.png',
    description: 'Spicy taco with chicken and salsa.',
    price: 129.99,
    restaurant: 'Subway',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm25',
    name: 'Masala Dosa',
    imagePath: 'assets/images/dosa.png',
    description: 'Crispy dosa filled with spiced potato filling.',
    price: 99.99,
    restaurant: 'Spice Villa',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm26',
    name: 'Masala Dosa',
    imagePath: 'assets/images/south1.png',
    description: 'Crispy dosa filled with spiced potato filling.',
    price: 109.00,
    restaurant: 'Chaayos',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm27',
    name: 'Masala Dosa',
    imagePath: 'assets/images/south2.png',
    description: 'Chappati with spiced potato filling.',
    price: 100.00,
    restaurant: 'Chaayos',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm28',
    name: 'Hamuburger',
    imagePath: 'assets/images/hamuburger.png',
    description: 'A burger with spiced potato filling.',
    price: 150.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Vegetarian (potato-based)
  ),
  Meal(
    id: 'm29',
    name: 'Bucket Chicken',
    imagePath: 'assets/images/bucketchiken.png',
    description: 'A bucket full of crisp chicken.',
    price: 250.00,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm30',
    name: 'Chicken Wing',
    imagePath: 'assets/images/wing.png',
    description: 'A delicious Chicken Wing.',
    price: 99.99,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm31',
    name: 'Tandoori Chicken',
    imagePath: 'assets/images/tandoorichicken.png',
    description: 'A Fresh Tandoori Chicken meal.',
    price: 175.00,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm32',
    name: 'Grilled Chicken',
    imagePath: 'assets/images/grilledchicken.png',
    description: 'A delicious Grilled Chicken.',
    price: 199.99,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm33',
    name: 'Chicken Stick',
    imagePath: 'assets/images/chickenstick.png',
    description: 'A delicious meal made with the freshest ingredients.',
    price: 149.99,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm34',
    name: 'Small Bucket Chicken',
    imagePath: 'assets/images/smallbucket.png',
    description: 'A Small Bucket Crisp Chicken.',
    price: 130.99,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm35',
    name: 'Pizza',
    imagePath: 'assets/images/pizza0.png',
    description: 'Cheesy and tasty pizza to fulfill your hunger.',
    price: 199.99,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Assumed vegetarian (cheese pizza)
  ),
  Meal(
    id: 'm36',
    name: 'Pepperoni Pizza',
    imagePath: 'assets/images/pizza22.png',
    description: 'Italian-style pizza loaded with flavors.',
    price: 120.99,
    restaurant: 'Pizza Hut',
    isEcoFriendly: false, // Non-vegetarian (pepperoni)
  ),
  Meal(
    id: 'm37',
    name: 'Cheese Pizza',
    imagePath: 'assets/images/pizza2.png',
    description: 'Cheesy and tasty pizza to fulfill your hunger.',
    price: 150.00,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm38',
    name: 'Pizza Margherita',
    imagePath: 'assets/images/pizza3.png',
    description: 'Italian-style pizza loaded with flavors.',
    price: 120.99,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm39',
    name: 'Burger Potato',
    imagePath: 'assets/images/m1.png',
    description: 'A burger with spiced potato filling.',
    price: 160.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm40',
    name: 'Potato Burger',
    imagePath: 'assets/images/m2.png',
    description: 'A burger spiced potato filling.',
    price: 170.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm41',
    name: 'Potato Maggie',
    imagePath: 'assets/images/m3.png',
    description: 'A burger with filling.',
    price: 100.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian (assumed potato-based)
  ),
  Meal(
    id: 'm42',
    name: 'Burger Potato',
    imagePath: 'assets/images/m4.png',
    description: 'A burger with spiced potato filling.',
    price: 190.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm43',
    name: 'Burger Potato',
    imagePath: 'assets/images/m5.png',
    description: 'A burger with spiced potato filling.',
    price: 180.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm44',
    name: 'Burger Potato',
    imagePath: 'assets/images/m6.png',
    description: 'A burger with spiced potato filling.',
    price: 160.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm45',
    name: 'Pizza 1',
    imagePath: 'assets/images/m5.png',
    description: 'A burger with spiced potato filling.',
    price: 180.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Assumed vegetarian (name suggests pizza, but description is burger-like)
  ),
  Meal(
    id: 'm46',
    name: 'Burger Whole',
    imagePath: 'assets/images/m6.png',
    description: 'A burger with spiced potato filling.',
    price: 180.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm47',
    name: 'Coffee Drink',
    imagePath: 'assets/images/coffee.png',
    description: 'Tasty and savoury',
    price: 90.00,
    restaurant: 'Spice Villa',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm48',
    name: 'Donuts',
    imagePath: 'assets/images/m2.png',
    description: 'Tasty and savoury',
    price: 100.00,
    restaurant: 'Spice Villa',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm49',
    name: 'Donuts B',
    imagePath: 'assets/images/d1.png',
    description: 'Very Testy and savoury',
    price: 100.00,
    restaurant: 'North India',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm50',
    name: 'Donuts Hd',
    imagePath: 'assets/images/d2.png',
    description: 'Sweety Donuts',
    price: 100.00,
    restaurant: 'StarBucks',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm52',
    name: 'Donuts Sweeter',
    imagePath: 'assets/images/d3.png',
    description: 'Very Swwety Donuts',
    price: 130.00,
    restaurant: 'Dunkin Donuts',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm53',
    name: 'Donuts Sweet Sugar',
    imagePath: 'assets/images/d4.png',
    description: 'Tasty and savoury',
    price: 200.00,
    restaurant: 'Dunkin Donuts',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm54',
    name: 'Donuts',
    imagePath: 'assets/images/d5.png',
    description: 'Tasty and savoury',
    price: 140.00,
    restaurant: 'Domino\'s',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm55',
    name: 'Vanilla Ice Cream',
    imagePath: 'assets/images/i5.png',
    description: 'Classic creamy vanilla with rich flavor',
    price: 140.00,
    restaurant: 'Taco Bell',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm56',
    name: 'Chocolate Ice Cream',
    imagePath: 'assets/images/i1.png',
    description: 'Decadent chocolate with cocoa richness',
    price: 160.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm57',
    name: 'Strawberry Ice Cream',
    imagePath: 'assets/images/i4.png',
    description: 'Fresh strawberry swirls in creamy base',
    price: 150.00,
    restaurant: 'StarBucks',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm58',
    name: 'Butterscotch Ice Cream',
    imagePath: 'assets/images/i3.png',
    description: 'Caramelized butterscotch with crunchy nuts',
    price: 180.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm59',
    name: 'Mint Chocolate Chip Ice Cream',
    imagePath: 'assets/images/i2.png',
    description: 'Refreshing mint with chocolate chunks',
    price: 170.00,
    restaurant: 'KFC',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm60',
    name: 'Cookies & Cream Ice Cream',
    imagePath: 'assets/images/i6.png',
    description: 'Vanilla ice cream with chocolate cookie pieces',
    price: 165.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm61',
    name: 'Classic Coffee',
    imagePath: 'assets/images/c1.png',
    description: 'Rich and aromatic filter coffee',
    price: 80.00,
    restaurant: 'Tea Post',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm62',
    name: 'Iced Coffee',
    imagePath: 'assets/images/c2.png',
    description: 'Chilled coffee with creamy froth',
    price: 120.00,
    restaurant: 'Dunkin Donuts',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm63',
    name: 'Caramel Coffee',
    imagePath: 'assets/images/c3.png',
    description: 'Sweet caramel infused coffee delight',
    price: 150.00,
    restaurant: 'Papa Johns',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm64',
    name: 'Hazelnut Coffee',
    imagePath: 'assets/images/c4.png',
    description: 'Nutty flavored aromatic coffee',
    price: 140.00,
    restaurant: 'Subway',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm65',
    name: 'Vanilla Coffee',
    imagePath: 'assets/images/c5.png',
    description: 'Smooth vanilla flavored coffee',
    price: 130.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm66',
    name: 'Mocha Coffee',
    imagePath: 'assets/images/c7.png',
    description: 'Chocolate coffee combination',
    price: 160.00,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm67',
    name: 'Chocolate Cake',
    imagePath: 'assets/images/ck1.png',
    description: 'Rich and moist chocolate layered cake',
    price: 220.00,
    restaurant: 'Baskin Robbins',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm68',
    name: 'Vanilla Cake',
    imagePath: 'assets/images/ck2.png',
    description: 'Light and fluffy vanilla sponge cake',
    price: 200.00,
    restaurant: 'Dunkin Donuts',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm69',
    name: 'Red Velvet Cake',
    imagePath: 'assets/images/ck3.png',
    description: 'Creamy red velvet with cheese frosting',
    price: 280.00,
    restaurant: 'Domino\'s',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm70',
    name: 'Black Forest Cake',
    imagePath: 'assets/images/ck4.png',
    description: 'Chocolate cake with cherries and cream',
    price: 250.00,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm71',
    name: 'Cheese Cake',
    imagePath: 'assets/images/ck5.png',
    description: 'Creamy New York style cheesecake',
    price: 240.00,
    restaurant: 'Subway',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm72',
    name: 'Butterscotch Cake',
    imagePath: 'assets/images/ck6.png',
    description: 'Caramel butterscotch layered cake',
    price: 230.00,
    restaurant: 'KFC',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm73',
    name: 'Masala Chai',
    imagePath: 'assets/images/a1.png',
    description: 'Traditional spiced Indian tea with milk',
    price: 50.00,
    restaurant: 'Tea Post',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm74',
    name: 'Ginger Chai',
    imagePath: 'assets/images/a2.png',
    description: 'Hot tea with fresh ginger flavor',
    price: 55.00,
    restaurant: 'Cafe Coffee Day',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm75',
    name: 'Cardamom Chai',
    imagePath: 'assets/images/a3.png',
    description: 'Aromatic tea with cardamom essence',
    price: 60.00,
    restaurant: 'Tea Post',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm76',
    name: 'Lemon Chai',
    imagePath: 'assets/images/a4.png',
    description: 'Refreshing tea with lemon twist',
    price: 45.00,
    restaurant: 'Cafe Coffee Day',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm77',
    name: 'Tulsi Chai',
    imagePath: 'assets/images/a5.png',
    description: 'Healthy tea with holy basil leaves',
    price: 65.00,
    restaurant: 'Papa Johns',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm78',
    name: 'Elaichi Chai',
    imagePath: 'assets/images/a6.png',
    description: 'Flavorful tea with cardamom spices',
    price: 58.00,
    restaurant: 'Subway',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm79',
    name: 'Chinese Hakka Noodles',
    imagePath: 'assets/images/x1.png',
    description: 'Stir-fried noodles with vegetables',
    price: 180.00,
    restaurant: 'Mainland China',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm80',
    name: 'Chinese Veg Manchurian',
    imagePath: 'assets/images/x2.png',
    description: 'Crispy vegetable balls in tangy sauce',
    price: 220.00,
    restaurant: 'Domino\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm81',
    name: 'Chinese Vegetable Fried Rice',
    imagePath: 'assets/images/x3.png',
    description: 'Classic fried rice with fresh veggies',
    price: 160.00,
    restaurant: 'Mainland China',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm82',
    name: 'Chinese Spring Rolls',
    imagePath: 'assets/images/x4.png',
    description: 'Crispy rolls with vegetable filling',
    price: 140.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm83',
    name: 'Chinese Chilli Potatoes',
    imagePath: 'assets/images/x5.png',
    description: 'Spicy fried potatoes with sauces',
    price: 150.00,
    restaurant: 'Subway',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm84',
    name: 'Chinese Schezwan Noodles',
    imagePath: 'assets/images/x6.png',
    description: 'Spicy noodles with Schezwan sauce',
    price: 190.00,
    restaurant: 'Mainland China',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm85',
    name: 'French Fries Classic',
    imagePath: 'assets/images/f1.png',
    description: 'Crispy golden potato fries',
    price: 99.00,
    restaurant: 'McDonalds',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm86',
    name: 'French Fries Cheese',
    imagePath: 'assets/images/f2.png',
    description: 'Fries topped with melted cheese',
    price: 129.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm87',
    name: 'French Fries Peri Peri',
    imagePath: 'assets/images/f3.png',
    description: 'Spicy fries with peri peri seasoning',
    price: 119.00,
    restaurant: 'KFC',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm88',
    name: 'French Fries Loaded',
    imagePath: 'assets/images/f4.png',
    description: 'Fries with cheese, herbs and sauces',
    price: 149.00,
    restaurant: 'Domino\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm89',
    name: 'French Fries Curly',
    imagePath: 'assets/images/f5.png',
    description: 'Spiral cut seasoned potato fries',
    price: 110.00,
    restaurant: 'Pizza Hut',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm90',
    name: 'French Fries Salted',
    imagePath: 'assets/images/f6.png',
    description: 'Classic fries with perfect salt',
    price: 89.00,
    restaurant: 'Subway',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm91',
    name: 'Tacos Supreme',
    imagePath: 'assets/images/t1.png',
    description: 'Crispy tortillas with seasoned filling',
    price: 180.00,
    restaurant: 'Taco Bell',
    isEcoFriendly: false, // Assumed non-vegetarian (seasoned filling)
  ),
  Meal(
    id: 'm92',
    name: 'Tacos Deluxe',
    imagePath: 'assets/images/t2.png',
    description: 'Premium tacos with fresh toppings',
    price: 220.00,
    restaurant: 'Wendy\'s',
    isEcoFriendly: false, // Assumed non-vegetarian
  ),
  Meal(
    id: 'm93',
    name: 'Tacos Fiesta',
    imagePath: 'assets/images/t3.png',
    description: 'Festive tacos with colorful ingredients',
    price: 160.00,
    restaurant: 'KFC',
    isEcoFriendly: false, // Assumed non-vegetarian
  ),
  Meal(
    id: 'm94',
    name: 'Tacos Crunch',
    imagePath: 'assets/images/t4.png',
    description: 'Crunchy tacos with textured shell',
    price: 140.00,
    restaurant: 'Pizza Hut',
    isEcoFriendly: false, // Assumed non-vegetarian
  ),
  Meal(
    id: 'm95',
    name: 'Tacos Spicy',
    imagePath: 'assets/images/t5.png',
    description: 'Hot and spicy tacos with chili',
    price: 150.00,
    restaurant: 'Domino\'s',
    isEcoFriendly: false, // Assumed non-vegetarian
  ),
  Meal(
    id: 'm96',
    name: 'Tacos Classic',
    imagePath: 'assets/images/t6.png',
    description: 'Traditional Mexican style tacos',
    price: 130.00,
    restaurant: 'Subway',
    isEcoFriendly: false, // Assumed non-vegetarian
  ),
  Meal(
    id: 'm97',
    name: 'Pasta Alfredo',
    imagePath: 'assets/images/p1.png',
    description: 'Creamy white sauce pasta with cheese',
    price: 220.00,
    restaurant: 'Papa John\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm98',
    name: 'Pasta Arrabbiata',
    imagePath: 'assets/images/p2.png',
    description: 'Spicy tomato sauce pasta',
    price: 190.00,
    restaurant: 'Mainland China',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm99',
    name: 'Pasta Carbonara',
    imagePath: 'assets/images/p3.png',
    description: 'Classic pasta with eggs and cheese',
    price: 240.00,
    restaurant: 'Mainland China',
    isEcoFriendly: false, // Eggs and possible bacon
  ),
  Meal(
    id: 'm100',
    name: 'Pasta Marinara',
    imagePath: 'assets/images/p4.png',
    description: 'Fresh tomato and herb pasta',
    price: 180.00,
    restaurant: 'Saravana Bhavan',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm101',
    name: 'Pasta Pesto',
    imagePath: 'assets/images/p5.png',
    description: 'Basil pesto sauce with pasta',
    price: 210.00,
    restaurant: 'Wendy\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm102',
    name: 'Pasta Primavera',
    imagePath: 'assets/images/p6.png',
    description: 'Pasta with fresh spring vegetables',
    price: 200.00,
    restaurant: 'Chaayos',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm103',
    name: 'Desserts Platter',
    imagePath: 'assets/images/de1.png',
    description: 'Assorted sweet treats selection',
    price: 280.00,
    restaurant: 'Baskin Robbins',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm104',
    name: 'Desserts Delight',
    imagePath: 'assets/images/de2.png',
    description: 'Chocolate and caramel fusion',
    price: 220.00,
    restaurant: 'Wendy\'s',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm105',
    name: 'Desserts Fantasy',
    imagePath: 'assets/images/de3.png',
    description: 'Creamy mousse with berry compote',
    price: 250.00,
    restaurant: 'Baskin Robbins',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm106',
    name: 'Dessert Paradise',
    imagePath: 'assets/images/de4.png',
    description: 'Layered pastry with custard',
    price: 210.00,
    restaurant: 'Papa John\'s',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm107',
    name: 'Desserts Dream',
    imagePath: 'assets/images/de5.png',
    description: 'Vanilla and chocolate swirl',
    price: 190.00,
    restaurant: 'Taco Bell',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm108',
    name: 'Desserts Magic',
    imagePath: 'assets/images/de6.png',
    description: 'Nutty caramel crunch delight',
    price: 230.00,
    restaurant: 'Haldiram\'s',
    isEcoFriendly: true, // Vegetarian dessert
  ),
  Meal(
    id: 'm109',
    name: 'North Indian Thali',
    imagePath: 'assets/images/n1.png',
    description: 'Complete meal with variety of dishes',
    price: 320.00,
    restaurant: 'Saravana Bhavan',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm110',
    name: 'North Indian Curry',
    imagePath: 'assets/images/n2.png',
    description: 'Rich and creamy gravy with spices',
    price: 240.00,
    restaurant: 'Saravana Bhavan',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm111',
    name: 'North Indian Biryani',
    imagePath: 'assets/images/n3.png',
    description: 'Fragrant rice with spices and herbs',
    price: 280.00,
    restaurant: 'Spice Villa',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm112',
    name: 'North Indian Naan',
    imagePath: 'assets/images/n4.png',
    description: 'Soft tandoor-baked bread',
    price: 90.00,
    restaurant: 'Wendy\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm113',
    name: 'North Indian Dal',
    imagePath: 'assets/images/n5.png',
    description: 'Slow-cooked lentil preparation',
    price: 150.00,
    restaurant: 'Mainland China',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm114',
    name: 'North Indian Kebab',
    imagePath: 'assets/images/n6.png',
    description: 'Grilled spiced meat delicacy',
    price: 260.00,
    restaurant: 'Chaayos',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm115',
    name: 'Sandwich Club',
    imagePath: 'assets/images/sa1.png',
    description: 'Triple decker with chicken and bacon',
    price: 180.00,
    restaurant: 'Subway',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm116',
    name: 'Sandwich Veggie',
    imagePath: 'assets/images/sa2.png',
    description: 'Fresh vegetable loaded sandwich',
    price: 150.00,
    restaurant: 'Subway',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm117',
    name: 'Sandwich Grilled',
    imagePath: 'assets/images/sa3.png',
    description: 'Toasted sandwich with melted cheese',
    price: 160.00,
    restaurant: 'Haldiram\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm118',
    name: 'Sandwich Classic',
    imagePath: 'assets/images/sa4.png',
    description: 'Traditional white bread sandwich',
    price: 140.00,
    restaurant: 'Domino\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm119',
    name: 'Sandwich Supreme',
    imagePath: 'assets/images/sa5.png',
    description: 'Premium ingredients with special sauce',
    price: 200.00,
    restaurant: 'Saravana Bhavan',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm120',
    name: 'Sandwich Deluxe',
    imagePath: 'assets/images/sa6.png',
    description: 'Gourmet sandwich with fresh herbs',
    price: 190.00,
    restaurant: 'Spice Villa',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm121',
    name: 'Beverages Cooler',
    imagePath: 'assets/images/b1.png',
    description: 'Refreshing chilled summer drink',
    price: 120.00,
    restaurant: 'Baskin Robbins',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm122',
    name: 'Beverages Fizz',
    imagePath: 'assets/images/b2.png',
    description: 'Sparkling carbonated refreshment',
    price: 90.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm123',
    name: 'Beverages Fresh',
    imagePath: 'assets/images/b3.png',
    description: 'Freshly squeezed fruit juice',
    price: 110.00,
    restaurant: 'Haldiram\'s',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm124',
    name: 'Beverages Chill',
    imagePath: 'assets/images/b4.png',
    description: 'Iced cool thirst quencher',
    price: 100.00,
    restaurant: 'Cafe Coffee Day',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm125',
    name: 'Beverages Sparkle',
    imagePath: 'assets/images/b5.png',
    description: 'Bubbly and energizing drink',
    price: 95.00,
    restaurant: 'KFC',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm126',
    name: 'Beverages Twist',
    imagePath: 'assets/images/b6.png',
    description: 'Citrus infused refreshing beverage',
    price: 105.00,
    restaurant: 'Cafe Coffee Day',
    isEcoFriendly: true, // Low-impact drink
  ),
  Meal(
    id: 'm127',
    name: 'Snacks Platter',
    imagePath: 'assets/images/sn1.png',
    description: 'Assorted mix of crispy snacks',
    price: 160.00,
    restaurant: 'Haldiram\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm128',
    name: 'Snacks Crispy',
    imagePath: 'assets/images/sn2.png',
    description: 'Golden fried crunchy bites',
    price: 120.00,
    restaurant: 'Haldiram\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm129',
    name: 'Snacks Munch',
    imagePath: 'assets/images/sn3.png',
    description: 'Perfect for quick hunger pangs',
    price: 100.00,
    restaurant: 'Haldiram\'s',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm130',
    name: 'Snacks Bites',
    imagePath: 'assets/images/sn4.png',
    description: 'Small flavorful snack portions',
    price: 90.00,
    restaurant: 'Dunkin\' Donuts',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm131',
    name: 'Snacks Crunch',
    imagePath: 'assets/images/sn5.png',
    description: 'Satisfying crispy texture',
    price: 110.00,
    restaurant: 'Subway',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm132',
    name: 'Snacks Mix',
    imagePath: 'assets/images/sn6.png',
    description: 'Variety of savory treats',
    price: 140.00,
    restaurant: 'Dunkin\' Donuts',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm133',
    name: 'South Indian Items Mix',
    imagePath: 'assets/images/south1.png',
    description: 'Variety of savory treats',
    price: 140.00,
    restaurant: 'Chaayos',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm134',
    name: 'South Indian Items Yrk',
    imagePath: 'assets/images/south2.png',
    description: 'Variety of savory treats',
    price: 140.00,
    restaurant: 'Chaayos',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm135',
    name: 'South Indian Items Meg Chapati',
    imagePath: 'assets/images/south3.png',
    description: 'Variety of savory treats',
    price: 140.00,
    restaurant: 'Saravana Bhavan',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm136',
    name: 'South Indian Items Sup',
    imagePath: 'assets/images/south4.png',
    description: 'Variety of savory treats',
    price: 140.00,
    restaurant: 'Saravana Bhavan',
    isEcoFriendly: true, // Vegetarian
  ),
  Meal(
    id: 'm137',
    name: 'Fried Chicken Classic',
    imagePath: 'assets/images/r1.png',
    description: 'Crispy golden fried chicken pieces',
    price: 220.00,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm138',
    name: 'Fried Chicken Spicy',
    imagePath: 'assets/images/r2.png',
    description: 'Hot and spicy seasoned chicken',
    price: 240.00,
    restaurant: 'BurgerKing',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm139',
    name: 'Fried Chicken Crispy',
    imagePath: 'assets/images/r3.png',
    description: 'Extra crunchy coating',
    price: 210.00,
    restaurant: 'Pizza Hut',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm140',
    name: 'Fried Chicken Tenders',
    imagePath: 'assets/images/r4.png',
    description: 'Juicy chicken strips',
    price: 200.00,
    restaurant: 'Domino\'s',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm141',
    name: 'Fried Chicken Wings',
    imagePath: 'assets/images/r5.png',
    description: 'Bite-sized wing pieces',
    price: 180.00,
    restaurant: 'Subway',
    isEcoFriendly: false, // Non-vegetarian
  ),
  Meal(
    id: 'm142',
    name: 'Fried Chicken Deluxe',
    imagePath: 'assets/images/r6.png',
    description: 'Premium quality chicken',
    price: 260.00,
    restaurant: 'KFC',
    isEcoFriendly: false, // Non-vegetarian
  ),
];