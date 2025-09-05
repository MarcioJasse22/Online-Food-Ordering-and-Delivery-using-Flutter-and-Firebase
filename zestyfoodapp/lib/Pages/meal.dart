class Meal {
  final String id;
  final String name;
  final String imagePath;
  final String description;
  final double price;
  final String restaurant;
  final bool isEcoFriendly;

  Meal({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.description,
    required this.price,
    required this.restaurant,
    this.isEcoFriendly = false,
  });
}