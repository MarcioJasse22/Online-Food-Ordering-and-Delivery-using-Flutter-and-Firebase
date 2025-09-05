import 'package:flutter/foundation.dart';
import 'package:zestyfoodapp/Pages/meal.dart';
import 'package:zestyfoodapp/Pages/cart_provider.dart'; // Import to use CartItem

class OrderItem {
  final String id;
  final List<CartItem> items; // Using CartItem from your cart_provider
  final double totalAmount;
  final DateTime orderDate;
  final String status;
  final String deliveryAddress;

  OrderItem({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    required this.status,
    required this.deliveryAddress,
  });

  // Calculate total items in the order
  int get totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Get order time formatted
  String get formattedTime {
    return "${orderDate.hour.toString().padLeft(2, '0')}:${orderDate.minute.toString().padLeft(2, '0')}";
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
    return "${orderDate.day} ${months[orderDate.month - 1]} ${orderDate.year}";
  }

  // Convert CartItems to Meals for display purposes
  List<Meal> get meals {
    return items
        .map(
          (item) => Meal(
            id: item.id,
            name: item.name,
            imagePath: item.imagePath,
            description: '', // CartItem doesn't have description
            price: item.price,
            restaurant: item.restaurant,
          ),
        )
        .toList();
  }
}

class OrdersProvider with ChangeNotifier {
  final List<OrderItem> _orders = [];

  List<OrderItem> get orders {
    return [..._orders];
  }

  // Get total number of orders
  int get orderCount {
    return _orders.length;
  }

  // Get orders by status
  List<OrderItem> getOrdersByStatus(String status) {
    return _orders.where((order) => order.status == status).toList();
  }

  // Add a new order (with default address for now)
  void addOrder(List<CartItem> cartItems, double total, [String? address]) {
    _orders.insert(
      0, // Add to beginning for newest first
      OrderItem(
        id: DateTime.now().toString(),
        items: List.from(cartItems), // Create a copy of cart items
        totalAmount: total,
        orderDate: DateTime.now(),
        status: 'Confirmed',
        deliveryAddress: address ?? '123 Main Street, Rajkot, Gujarat',
      ),
    );
    notifyListeners();
  }

  // Update order status
  void updateOrderStatus(String orderId, String newStatus) {
    final orderIndex = _orders.indexWhere((order) => order.id == orderId);
    if (orderIndex >= 0) {
      _orders[orderIndex] = OrderItem(
        id: _orders[orderIndex].id,
        items: _orders[orderIndex].items,
        totalAmount: _orders[orderIndex].totalAmount,
        orderDate: _orders[orderIndex].orderDate,
        status: newStatus,
        deliveryAddress: _orders[orderIndex].deliveryAddress,
      );
      notifyListeners();
    }
  }

  // Cancel an order
  void cancelOrder(String orderId) {
    updateOrderStatus(orderId, 'Cancelled');
  }

  // Mark order as delivered
  void markAsDelivered(String orderId) {
    updateOrderStatus(orderId, 'Delivered');
  }

  // Get order by ID
  OrderItem? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Clear all orders (for testing purposes)
  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }

  // Add some sample orders for demonstration
  void addSampleOrders() {
    // Sample Order 1
    _orders.add(
      OrderItem(
        id: 'order_001',
        items: [
          CartItem(
            id: 'm1',
            name: 'Burger',
            imagePath: 'assets/images/burger.png',
            price: 149.99,
            restaurant: 'BurgerKing',
            quantity: 1,
          ),
          CartItem(
            id: 'm8',
            name: 'French Fries',
            imagePath: 'assets/images/fries.png',
            price: 99.99,
            restaurant: 'McDonalds',
            quantity: 1,
          ),
        ],
        totalAmount: 249.98,
        orderDate: DateTime.now().subtract(Duration(hours: 2)),
        status: 'Delivered',
        deliveryAddress: '123 Main Street, Rajkot, Gujarat',
      ),
    );

    // Sample Order 2
    _orders.add(
      OrderItem(
        id: 'order_002',
        items: [
          CartItem(
            id: 'm2',
            name: 'Pizza',
            imagePath: 'assets/images/pizza.png',
            price: 199.99,
            restaurant: 'Pizza Hut',
            quantity: 1,
          ),
        ],
        totalAmount: 199.99,
        orderDate: DateTime.now().subtract(Duration(minutes: 30)),
        status: 'On the way',
        deliveryAddress: '123 Main Street, Rajkot, Gujarat',
      ),
    );

    // Sample Order 3
    _orders.add(
      OrderItem(
        id: 'order_003',
        items: [
          CartItem(
            id: 'm12',
            name: 'Chicken 65 Biryani',
            imagePath: 'assets/images/chicken65.png',
            price: 335.00,
            restaurant: 'Biryani By Kilo',
            quantity: 1,
          ),
          CartItem(
            id: 'm6',
            name: 'Coffee',
            imagePath: 'assets/images/coffee.png',
            price: 100.00,
            restaurant: 'Starbucks',
            quantity: 2,
          ),
        ],
        totalAmount: 535.00,
        orderDate: DateTime.now().subtract(Duration(days: 1)),
        status: 'Delivered',
        deliveryAddress: '123 Main Street, Rajkot, Gujarat',
      ),
    );

    notifyListeners();
  }
}
