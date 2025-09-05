import 'package:zestyfoodapp/Pages/meal.dart';

class Order {
  final String id;
  final List<Meal> meals; // Changed from CartItem to Meal
  final double total; // Renamed from 'total' to match
  final DateTime dateTime; // This is fine
  final String status; // Added - required for OrdersPage
  final String deliveryAddress; // Added - required for OrdersPage

  Order({
    required this.id,
    required this.meals,
    required this.total,
    required this.dateTime,
    required this.status,
    required this.deliveryAddress,
  });

  // Calculate total items in the order
  int get totalItems {
    return meals.length;
  }

  // Get order time formatted
  String get formattedTime {
    return "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
  }

  // Get order date formatted
  String get formattedDate {
    List<String> months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return "${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}";
  }

  // Helper getter for totalAmount (to match OrdersProvider)
  double get totalAmount => total;
}
