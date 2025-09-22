import 'package:flutter/material.dart';

class StoreController with ChangeNotifier {
  final TextEditingController searchController = TextEditingController();
  // Default selected item
  String selectedCategory = "Sports Nutrition";

  final List<String> categories = [
    "Beauty care",
    "Sports Nutrition",
    "Supplements",
    "Home Healthcare",
    "Baby Care",
    "Personal Care",
  ];
  final List<String> categoriesicon = [
    "assets/images/icon_beautycare.png",
    "assets/images/icon_sportsnutrition.png",
    "assets/images/icon_supplements.png",
    "assets/images/icon_homehealthcare.png",
    "assets/images/icon_babycare.png",
    "assets/images/icon_personalcare.png",
  ];
}
