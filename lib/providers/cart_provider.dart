import 'package:flutter/material.dart';
import '../models/food_model.dart';

class CartItem {
  final FoodModel food;
  int quantity;

  CartItem({
    required this.food,
    this.quantity = 1,
  });
}

class CartProvider with ChangeNotifier {

  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  /// TOTAL ITEMS COUNT
  int get itemCount {

    int total = 0;

    _items.forEach((key, item) {
      total += item.quantity;
    });

    return total;
  }

  /// TOTAL PRICE
  double get totalPrice {

    double total = 0;

    _items.forEach((key, item) {
      total += item.food.price * item.quantity;
    });

    return total;
  }

  /// ADD ITEM (ONLY ONCE FROM REELS)
  bool addItem(FoodModel food) {

    if (_items.containsKey(food.id)) {
      return false;
    }

    _items.putIfAbsent(
      food.id,
      () => CartItem(food: food, quantity: 1),
    );

    notifyListeners();
    return true;
  }

  /// REMOVE ITEM
  void removeItem(String foodId) {
    _items.remove(foodId);
    notifyListeners();
  }

  /// INCREASE QUANTITY
  void increaseQuantity(String foodId) {
    _items[foodId]!.quantity++;
    notifyListeners();
  }

  /// DECREASE QUANTITY
  void decreaseQuantity(String foodId) {

    if (_items[foodId]!.quantity > 1) {
      _items[foodId]!.quantity--;
    } else {
      _items.remove(foodId);
    }

    notifyListeners();
  }

  /// CLEAR CART
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}