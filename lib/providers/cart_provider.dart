import 'package:flutter/foundation.dart';
import 'package:ecommerce_app/screens/cart_screen.dart';

// -----------------------------------------------------------
// Part 1: CartItem Model
// -----------------------------------------------------------
class CartItem {
  final String id;      // Unique product ID
  final String name;
  final double price;
  int quantity;         // Can change

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,  // Default to 1 when added
  });
}

// -----------------------------------------------------------
// Part 2: CartProvider
// -----------------------------------------------------------
class CartProvider with ChangeNotifier {
  // Private list of items (cannot be accessed directly outside)
  final List<CartItem> _items = [];

  // Read-only getter for UI widgets
  List<CartItem> get items => _items;

  // Total number of items across all quantities
  int get itemCount {
    int total = 0;
    for (var item in _items) {
      total += item.quantity;
    }
    return total;
  }

  // Total price of all items
  double get totalPrice {
    double total = 0.0;
    for (var item in _items) {
      total += (item.price * item.quantity);
    }
    return total;
  }

  // Add item to cart
  void addItem(String id, String name, double price) {
    var index = _items.indexWhere((item) => item.id == id);

    if (index != -1) {
      // Already in cart → increase quantity
      _items[index].quantity++;
    } else {
      // Not in cart → add as new item
      _items.add(CartItem(id: id, name: name, price: price));
    }

    notifyListeners(); // Rebuild UI
  }

  // Remove item fully from cart
  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners(); // Rebuild UI
  }
}
