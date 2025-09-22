import 'package:flutter/material.dart';

class SigninController with ChangeNotifier {
  final TextEditingController phonenumberController = TextEditingController();
  final TextEditingController passController =
      TextEditingController(); //password
  bool istermsandconditionChecked = false; //terms and condition checkbox
}
