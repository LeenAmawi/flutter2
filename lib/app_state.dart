import 'package:flutter/material.dart';

class AppState {
  static final ValueNotifier<List<Map<String, dynamic>>> favorites =
  ValueNotifier<List<Map<String, dynamic>>>([]);

  static final List<Map<String, dynamic>> cart = [];

  static String _keyOf(Map<String, dynamic> item) {
    final id = item['id'];
    if (id != null && id.toString().trim().isNotEmpty) {
      return id.toString();
    }
    return (item['name'] ?? '').toString();
  }

  static void addToCart(BuildContext context, Map<String, dynamic> item) {
    final key = _keyOf(item);
    final qtyToAdd = (item['quantity'] ?? 1) as int;

    final index = cart.indexWhere((x) => _keyOf(x) == key);

    if (index != -1) {
      final currentQty = (cart[index]['quantity'] ?? 1) as int;
      cart[index]['quantity'] = currentQty + qtyToAdd;
    } else {
      item['quantity'] = qtyToAdd;
      cart.add(item);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${item['name']} added to cart!"),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  static void toggleFavorite(Map<String, dynamic> product) {
    final list = List<Map<String, dynamic>>.from(favorites.value);
    final key = _keyOf(product);

    final exists = list.any((p) => _keyOf(p) == key);

    if (exists) {
      list.removeWhere((p) => _keyOf(p) == key);
    } else {
      list.add(product);
    }

    favorites.value = list;
  }

  static void removeFromCartByKey(String key) {
    cart.removeWhere((x) => _keyOf(x) == key);
  }


  static void clearCart() {
    cart.clear();
  }
}
