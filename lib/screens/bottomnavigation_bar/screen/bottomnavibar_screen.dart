import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/screens/home/screen/home_screen.dart';
import 'package:new_ecommerce_app/screens/orders/screens/orders_screen.dart';
import 'package:new_ecommerce_app/screens/profile/screen/profile_screen.dart';
import 'package:new_ecommerce_app/screens/response/screen/response_screen.dart';
import 'package:new_ecommerce_app/screens/store/screen/store_screen.dart';

class BottomnavibarScreen extends StatefulWidget {
  const BottomnavibarScreen({super.key});

  @override
  State<BottomnavibarScreen> createState() => _BottomnavibarScreenState();
}

List<Color> backgroundColors = [
  AppColors.white, // if you have these defined
  AppColors.mainColor,
  AppColors.mainColor,
  AppColors.mainColor,
];

class _BottomnavibarScreenState extends State<BottomnavibarScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: backgroundColors[_currentIndex],
      body: _getPage(_currentIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(15),
        ),
        margin: EdgeInsets.only(bottom: 10, right: 20, left: 20),
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 0),
            _buildNavItem(Icons.menu, 1),
            _buildNavItem(Icons.person, 2),
            _buildNavItem(Icons.shopping_cart, 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          SizedBox(height: 6),
          AnimatedContainer(
            duration: Duration(milliseconds: 250),
            height: isSelected ? 5 : 0,
            width: isSelected ? 5 : 0,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return HomeScreen();
      case 1:
        return ResponseScreen();
      case 2:
        return ProfileScreen();
      case 3:
        return StoreScreen(); // OrdersScreen();
      default:
        return HomeScreen();
    }
  }
}
