import 'package:flutter/material.dart';
//store here the cart items and notify listeners when changes occur
class CartProvider extends ChangeNotifier{
  final List<Map<String, dynamic>> cart = [];

  //List<Map<String, dynamic>> get cartItems => _cartItems;

  void addToCart(Map<String, dynamic> product) {
    cart.add(product);
    notifyListeners();
  }

  void removeFromCart(Map<String, dynamic> product) {
    cart.remove(product);
    notifyListeners();
  }
}