import 'package:flutter/widgets.dart';

class CartController with ChangeNotifier {
  int quantity = 1;
  final int minQuantity = 1;
  final int maxQuantity = 99;
  void increaseQuantity() {
    if (quantity < maxQuantity) {
      quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity() {
    if (quantity > minQuantity) {
      quantity--;
      notifyListeners();
    }
  }
}
