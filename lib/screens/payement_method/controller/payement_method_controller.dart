import 'package:flutter/widgets.dart';

class PayementMethodController with ChangeNotifier {
  bool isChecked = false;

  //add new card
  int? selectedCardIndex; // default selected card

  List<Map<String, String>> cards = [
    {
      "type": "Master Card",
      "number": "xxxx - xxxx - xxxx - 3237",
      "logo": "assets/images/mastercard_logo.png",
    },
    {
      "type": "Visa Master",
      "number": "xxxx - xxxx - xxxx - 8954",
      "logo": "assets/images/visa_logo.png",
    },
    {
      "type": "Master Card",
      "number": "xxxx - xxxx - xxxx - 3237",
      "logo": "assets/images/mastercard_logo.png",
    },
  ];
  void selectCard(int index) {
    selectedCardIndex = index;
    notifyListeners();
  }

  void deleteCard(int index) {
    cards.removeAt(index);
    if (selectedCardIndex == index) {
      selectedCardIndex = null;
    }
    notifyListeners();
  }

  void editCard(int index) {
    debugPrint("Edit card: ${cards[index]['type']}");
    // You can open a dialog or navigate to another screen here
  }

  void addNewCard() {
    cards.add({
      "type": "New Card",
      "number": "xxxx - xxxx - xxxx - 0000",
      "logo": "assets/images/mastercard.png",
    });
    notifyListeners();
  }
}
