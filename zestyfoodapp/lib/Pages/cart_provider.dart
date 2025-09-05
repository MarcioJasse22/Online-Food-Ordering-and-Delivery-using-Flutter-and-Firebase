import 'package:flutter/material.dart';
import 'package:zestyfoodapp/Pages/meal.dart';

class CartItem {
  final String id;
  final String name;
  final double price;
  final String imagePath;
  final String restaurant;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    required this.restaurant,
    this.quantity = 1,
  });
}

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  double get totalAmount {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  void addItem(Meal meal) {
    if (_items.containsKey(meal.id)) {
      _items.update(
        meal.id,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          name: existingCartItem.name,
          price: existingCartItem.price,
          imagePath: existingCartItem.imagePath,
          restaurant: existingCartItem.restaurant,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        meal.id,
        () => CartItem(
          id: meal.id,
          name: meal.name,
          price: meal.price,
          imagePath: meal.imagePath,
          restaurant: meal.restaurant,
        ),
      );
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) {
      return;
    }
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          name: existingCartItem.name,
          price: existingCartItem.price,
          imagePath: existingCartItem.imagePath,
          restaurant: existingCartItem.restaurant,
          quantity: existingCartItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}