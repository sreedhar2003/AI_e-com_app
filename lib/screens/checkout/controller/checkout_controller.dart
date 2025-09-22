import 'package:flutter/material.dart';

class CheckoutController with ChangeNotifier {
  //  bottomsheet
  List<String> instructions = [
    "Leave at door",
    "Leave with security",
    "Avoid calling",
    "Avoid ringing the bell",
  ];

  int selectedIndex = 0; // Default selected "Leave at door"
  void selectInstruction(int index) {
    selectedIndex = index; // update selection
    notifyListeners(); // refresh UI
  }
}
