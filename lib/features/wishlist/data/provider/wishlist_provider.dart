import 'package:flutter/material.dart';
import '../../../../core/models/product.dart';

class WishlistProvider extends ChangeNotifier {
  final List<Product> _wishlistItems = [];

  List<Product> get items => _wishlistItems;

  void toggleWishlist(Product product) {
    if (_wishlistItems.contains(product)) {
      _wishlistItems.remove(product);
    } else {
      _wishlistItems.add(product);
    }
    notifyListeners();
  }

  bool isFavorite(Product product) {
    return _wishlistItems.contains(product);
  }
}
