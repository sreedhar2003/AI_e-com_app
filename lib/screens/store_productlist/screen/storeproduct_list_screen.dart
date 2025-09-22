import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/orders/widgets/productorder_card.dart';
import 'package:new_ecommerce_app/screens/store_productlist/controller/storeproduct_list_controller.dart';
import 'package:provider/provider.dart';

class StoreproductListScreen extends StatefulWidget {
  const StoreproductListScreen({super.key});

  @override
  State<StoreproductListScreen> createState() => _StoreproductListScreenState();
}

class _StoreproductListScreenState extends State<StoreproductListScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StoreproductListController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 50,
                right: 20,
                left: 20,
                bottom: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: AppColors.mainColor,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Image.asset(
                            "assets/images/icon_menu.png",
                            // height: 17,
                            // width: 27,
                            // fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      sizedBoxWithWidth(10),
                      Text(
                        "Store Product List",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 19.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.grey.withOpacity(0.4),
                                spreadRadius: 0,
                                blurRadius: 8,
                                offset: Offset(2, 4),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            "assets/images/notification_icon.png",
                            height: 16,
                            width: 17,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxWithHeight(30),
                  // Row 1: Main categories
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      provider.mainCategories.length * 2 - 1,
                      (index) {
                        if (index.isOdd) {
                          return Container(
                            height: 29,
                            width: 1,
                            color: AppColors.grey,
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                          );
                        }
                        final itemIndex = index ~/ 2;
                        final isSelected =
                            provider.selectedMainIndex == itemIndex;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              provider.selectedMainIndex = itemIndex;
                            });
                          },
                          child: Text(
                            provider.mainCategories[itemIndex],
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isSelected ? Colors.black : Colors.orange,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  sizedBoxWithHeight(5),
                  // Row 2: Sub categories
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(
                      provider.subCategories.length * 2 - 1,
                      (index) {
                        if (index.isOdd) {
                          return Container(
                            height: 29,
                            width: 1,
                            color: AppColors.grey,
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                          );
                        }
                        final itemIndex = index ~/ 2;
                        final isSelected =
                            provider.selectedSubIndex == itemIndex;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              provider.selectedSubIndex = itemIndex;
                            });
                          },
                          child: Text(
                            provider.subCategories[itemIndex],
                            style: GoogleFonts.poppins(
                              fontSize: 9.sp,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isSelected
                                  ? AppColors.black
                                  : AppColors.grey,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(60),
                  topLeft: Radius.circular(60),
                ),
              ),
              child: Column(
                children: List.generate(
                  7,
                  (index) => ProductOrderCard(
                    orderontap: () {},
                    productname:
                        "Solgar Sweetest Dreams 30’s Vegetable Capsules ",
                    brand: "Solgar",
                    productimage: "assets/images/product_image.png",
                    aed: 35.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
