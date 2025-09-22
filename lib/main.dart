import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/screens/cart/controller/cart_controller.dart';
import 'package:new_ecommerce_app/screens/checkout/controller/checkout_controller.dart';
import 'package:new_ecommerce_app/screens/confirm_order/controller/confirm_order_controller.dart';
import 'package:new_ecommerce_app/screens/home/controller/home_controller.dart';
import 'package:new_ecommerce_app/screens/orders/controller/Orders_controller.dart';
import 'package:new_ecommerce_app/screens/payement_method/controller/payement_method_controller.dart';
import 'package:new_ecommerce_app/screens/profile/controller/profile_controller.dart';
import 'package:new_ecommerce_app/screens/response/controller/response_controller.dart';
import 'package:new_ecommerce_app/screens/signin/controller/signin_controller.dart';
import 'package:new_ecommerce_app/screens/signup/controller/signup_controller.dart';
import 'package:new_ecommerce_app/screens/signup/screen/signup_screen.dart';
import 'package:new_ecommerce_app/screens/store/controller/store_controller.dart';
import 'package:new_ecommerce_app/screens/store_productlist/controller/storeproduct_list_controller.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SignupController()),
        ChangeNotifierProvider(create: (context) => SigninController()),
        ChangeNotifierProvider(create: (context) => HomeController()),
        ChangeNotifierProvider(create: (context) => ProfileController()),
        ChangeNotifierProvider(create: (context) => ResponseController()),
        ChangeNotifierProvider(create: (context) => OrdersController()),
        ChangeNotifierProvider(create: (context) => CartController()),
        ChangeNotifierProvider(create: (context) => CheckoutController()),
        ChangeNotifierProvider(create: (context) => PayementMethodController()),
        ChangeNotifierProvider(create: (context) => ConfirmOrderController()),
        ChangeNotifierProvider(
          create: (context) => StoreproductListController(),
        ),
        ChangeNotifierProvider(create: (context) => StoreController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SignupScreen());
  }
}
