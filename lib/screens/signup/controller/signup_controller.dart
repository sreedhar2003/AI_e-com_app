import 'package:flutter/material.dart';

class SignupController with ChangeNotifier {
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController mobilenumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isChecked = false; //terms and condition checkbox
}
