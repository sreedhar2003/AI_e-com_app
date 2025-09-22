import 'package:flutter/widgets.dart';

class StoreproductListController with ChangeNotifier {
  final List<String> mainCategories = [
    "Proteins",
    "Amino Acids",
    "Protein Bars & Drinks",
    "Pre-workout&E",
  ];
  // Sub categories
  final List<String> subCategories = [
    "Whey Protein",
    "Isolate/Hydrolyzed Whey Proteins",
    "Protein Bars..",
  ];

  int selectedMainIndex = 0; // Default selected = Proteins
  int? selectedSubIndex;
}
