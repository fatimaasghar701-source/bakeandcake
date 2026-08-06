import 'package:flutter/material.dart';
import '../../../../core/models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(Product product) {
    // Check if item is already in cart
    for (var item in _items) {
      if (item.product.id == product.id) {
        item.quantity++;
        notifyListeners();
        return;
      }
    }
    // If not in cart, add new item
    _items.add(CartItem(product: product));
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  void updateQuantity(Product product, int delta) {
    for (var item in _items) {
      if (item.product.id == product.id) {
        item.quantity += delta;
        if (item.quantity <= 0) {
          _items.remove(item);
        }
        break;
      }
    }
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var item in _items) {
      // Remove '$' and parse double
      double price = double.tryParse(item.product.price.replaceAll('\$', '')) ?? 0;
      total += price * item.quantity;
    }
    return total;
  }
}
