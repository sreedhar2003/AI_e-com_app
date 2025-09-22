import 'package:flutter/cupertino.dart';

class ResponseController with ChangeNotifier {
  final TextEditingController searchController = TextEditingController();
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
