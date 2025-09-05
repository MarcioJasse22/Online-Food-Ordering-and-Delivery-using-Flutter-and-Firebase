import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestyfoodapp/Pages/meal.dart';
import 'package:zestyfoodapp/Pages/cart_provider.dart';
import 'package:zestyfoodapp/Pages/meal_details_page.dart';

class SearchPage extends StatefulWidget {
  final List<Meal> meals;
  final List<Map<String, String>> allCategories;

  const SearchPage({
    super.key,
    required this.meals,
    required this.allCategories,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "";
  String selectedCategory = "";
  String selectedSort = "popularity";
  List<String> selectedFilters = [];
  bool isSearching = false;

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

  final List<String> recentSearches = [
    "Pizza",
    "Burger",
    "Biryani",
    "Coffee",
    "Pasta",
  ];

  final List<String> popularSearches = [
    "Chicken Biryani",
    "Margherita Pizza",
    "Veg Burger",
    "Fried Chicken",
    "Ice Cream",
    "French Fries",
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Meal> getFilteredMeals() {
    List<Meal> filteredMeals = List.from(widget.meals); // Create a copy to avoid modifying original

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      filteredMeals = filteredMeals
          .where(
            (meal) =>
                meal.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                meal.restaurant.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                meal.description.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Filter by category
    if (selectedCategory.isNotEmpty && selectedCategory != "All") {
      filteredMeals = filteredMeals
          .where(
            (meal) => 
                meal.name.toLowerCase().contains(selectedCategory.toLowerCase()) ||
                // Also check if the category matches common food types
                _categoryMatches(meal, selectedCategory),
          )
          .toList();
    }

    // Apply filters
    if (selectedFilters.contains("pure_veg")) {
      filteredMeals = filteredMeals.where((meal) => meal.isEcoFriendly).toList();
    }
    
    if (selectedFilters.contains("rating_4_plus")) {
      // You can implement this based on your meal rating system
      // For now, we'll keep all items
    }

    // Apply sorting
    switch (selectedSort) {
      case "cost_low_high":
        filteredMeals.sort((a, b) => a.price.compareTo(b.price));
        break;
      case "cost_high_low":
        filteredMeals.sort((a, b) => b.price.compareTo(a.price));
        break;
      case "rating":
        // You can implement rating-based sorting here
        // For now, sort by name as placeholder
        filteredMeals.sort((a, b) => a.name.compareTo(b.name));
        break;
      case "delivery_time":
        // You can implement delivery time-based sorting here
        // For now, sort by restaurant name as placeholder
        filteredMeals.sort((a, b) => a.restaurant.compareTo(b.restaurant));
        break;
      default:
        // Keep default order (popularity) - could be based on some popularity score
        break;
    }

    return filteredMeals;
  }

  // Helper method to match categories more intelligently
  bool _categoryMatches(Meal meal, String category) {
    final categoryLower = category.toLowerCase();
    final mealName = meal.name.toLowerCase();
    final mealRestaurant = meal.restaurant.toLowerCase();
    
    // Add more intelligent category matching
    switch (categoryLower) {
      case 'burger':
        return mealName.contains('burger') || mealRestaurant.contains('burger');
      case 'pizza':
        return mealName.contains('pizza') || mealRestaurant.contains('pizza');
      case 'chinese':
        return mealName.contains('noodles') || mealName.contains('fried rice') || 
               mealName.contains('manchurian') || mealRestaurant.contains('china');
      case 'beverages':
        return mealName.contains('coffee') || mealName.contains('tea') || 
               mealName.contains('chai') || mealName.contains('juice');
      case 'desserts':
        return mealName.contains('cake') || mealName.contains('ice cream') || 
               mealName.contains('donut') || mealName.contains('dessert');
      case 'south indian':
        return mealName.contains('dosa') || mealName.contains('biryani') || 
               mealRestaurant.toLowerCase().contains('saravana');
      case 'north indian':
        return mealName.contains('naan') || mealName.contains('curry') || 
               mealName.contains('dal') || mealName.contains('kebab');
      default:
        return mealName.contains(categoryLower);
    }
  }

  void _performSearch(String query) {
    setState(() {
      searchQuery = query;
      _searchController.text = query;
      isSearching = true;
    });
  }

  void _clearSearch() {
    setState(() {
      searchQuery = "";
      _searchController.clear();
      selectedCategory = "";
      isSearching = false;
      selectedSort = "popularity";
      selectedFilters.clear();
    });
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
                      // Sort options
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
                      // Filter options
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

  Widget buildMealCard(Meal meal) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MealDetailsPage(meal: meal)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  meal.imagePath,
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.fastfood,
                        color: Colors.grey.shade400,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            meal.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (meal.isEcoFriendly)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'VEG',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      meal.restaurant,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      meal.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "₹${meal.price.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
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
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              "ADD",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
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
          ),
        ),
      ),
    );
  }

  Widget buildCategoryChip(String categoryName) {
    final bool isSelected = selectedCategory == categoryName;
    return GestureDetector(
      onTap: () {
        setState(() {
          if (selectedCategory == categoryName) {
            selectedCategory = "";
            if (searchQuery.isEmpty) {
              isSearching = false;
            }
          } else {
            selectedCategory = categoryName;
            isSearching = true;
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey.shade300,
          ),
        ),
        child: Text(
          categoryName,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredMeals = getFilteredMeals();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.trim();
                          isSearching = value.trim().isNotEmpty || selectedCategory.isNotEmpty;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search for food, restaurants...",
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey.shade500,
                        ),
                        suffixIcon: searchQuery.isNotEmpty
                            ? IconButton(
                                icon: Icon(
                                  Icons.clear,
                                  color: Colors.grey.shade500,
                                ),
                                onPressed: _clearSearch,
                              )
                            : IconButton(
                                icon: Icon(Icons.tune, color: Colors.orange),
                                onPressed: _showFilterOptions,
                              ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                  ),

                  // Categories
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: widget.allCategories
                          .map(
                            (category) => buildCategoryChip(category['name']!),
                          )
                          .toList(),
                    ),
                  ),

                  // Active filters
                  if (selectedFilters.isNotEmpty ||
                      selectedSort != "popularity")
                    Container(
                      margin: const EdgeInsets.only(top: 12),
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
                              labelStyle: TextStyle(
                                color: Colors.orange.shade800,
                              ),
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
                              labelStyle: TextStyle(
                                color: Colors.orange.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: isSearching || searchQuery.isNotEmpty
                  ? Column(
                      children: [
                        if (filteredMeals.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${filteredMeals.length} result${filteredMeals.length == 1 ? '' : 's'} found",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                IconButton(
                                  onPressed: _showFilterOptions,
                                  icon: Icon(Icons.tune, color: Colors.orange),
                                ),
                              ],
                            ),
                          ),
                        Expanded(
                          child: filteredMeals.isNotEmpty
                              ? ListView.builder(
                                  itemCount: filteredMeals.length,
                                  itemBuilder: (context, index) {
                                    return buildMealCard(filteredMeals[index]);
                                  },
                                )
                              : Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.search_off,
                                        size: 64,
                                        color: Colors.grey.shade400,
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        "No results found",
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.grey.shade600,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        "Try searching with different keywords",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey.shade500,
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      ElevatedButton(
                                        onPressed: _clearSearch,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.orange,
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('Clear Search'),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Recent Searches
                            const Text(
                              "Recent Searches",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: recentSearches
                                  .map(
                                    (search) => GestureDetector(
                                      onTap: () => _performSearch(search),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.history,
                                              size: 16,
                                              color: Colors.grey.shade600,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              search,
                                              style: TextStyle(
                                                color: Colors.grey.shade700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),

                            const SizedBox(height: 24),

                            // Popular Searches
                            const Text(
                              "Popular Searches",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: popularSearches
                                  .map(
                                    (search) => GestureDetector(
                                      onTap: () => _performSearch(search),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.orange.shade50,
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(
                                            color: Colors.orange.shade200,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.trending_up,
                                              size: 16,
                                              color: Colors.orange.shade700,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              search,
                                              style: TextStyle(
                                                color: Colors.orange.shade700,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}