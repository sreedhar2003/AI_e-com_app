import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/cart/controller/cart_controller.dart';
import 'package:new_ecommerce_app/screens/cart/widgets/cart_product_card.dart';
import 'package:new_ecommerce_app/screens/checkout/screen/checkout_screen.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CartController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.mainColor,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            size: 20,
            color: AppColors.plainblack,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Cart",
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            sizedBoxWithHeight(5),
            Text(
              "1 product",
              style: GoogleFonts.poppins(
                color: AppColors.grey,
                fontSize: 8.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: InkWell(
              onTap: () {},
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 6,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
                child: Image.asset(
                  "assets/images/favourite_icon.png",
                  // height: 17,
                  // width: 27,
                  // fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: List.generate(
                3,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: CartProductCard(
                    productname:
                        "Solgar Sweetest Dreams 30’s Vegetable Capsules ",
                    brand: "Solgar",
                    productimage: "assets/images/image_product.png",
                    aed: 35.5,
                    offerpercentage: 20,
                    orderontap: () {},
                    addfunction: () => provider.increaseQuantity(),
                    lessfunction: () => provider.decreaseQuantity(),
                    quantity: provider.quantity,
                  ),
                ),
              ),
            ),
            sizedBoxWithHeight(10),
            Container(
              height: 50.52,
              width: double.infinity,
              color: AppColors.white,
              padding: EdgeInsets.only(right: 10, left: 20),
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/coupon_logo.png",
                    height: 15,
                    width: 15,
                    fit: BoxFit.contain,
                  ),
                  sizedBoxWithWidth(10),
                  Text(
                    "Apply coupon",
                    style: GoogleFonts.poppins(
                      color: AppColors.grey,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "select",
                      style: GoogleFonts.poppins(
                        color: AppColors.blue,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            sizedBoxWithHeight(10),
            Container(
              width: double.infinity,
              color: AppColors.white,
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "order Summary (3 items)",
                    style: GoogleFonts.poppins(
                      color: AppColors.black,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  sizedBoxWithHeight(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Order Total",
                        style: GoogleFonts.poppins(
                          color: AppColors.grey,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "AED 100",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  sizedBoxWithHeight(5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "items Discount",
                        style: GoogleFonts.poppins(
                          color: AppColors.grey,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "AED 20",
                        style: GoogleFonts.poppins(
                          color: AppColors.green,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  sizedBoxWithHeight(5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "coupon discount",
                        style: GoogleFonts.poppins(
                          color: AppColors.grey,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "apply",
                        style: GoogleFonts.poppins(
                          color: AppColors.blue,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  sizedBoxWithHeight(5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "estimated VAT",
                        style: GoogleFonts.poppins(
                          color: AppColors.grey,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "AED 10",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  sizedBoxWithHeight(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "total amount",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "AED ",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "130",
                        style: GoogleFonts.poppins(
                          color: AppColors.red,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            sizedBoxWithHeight(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: 32.41,
                    width: 54.59,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: AppColors.white,
                    ),
                    child: Image.asset("assets/images/visa_logo.png"),
                  ),
                ),
                sizedBoxWithWidth(40),
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: 32.41,
                    width: 54.59,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: AppColors.white,
                    ),
                    child: Image.asset("assets/images/mastercard_logo.png"),
                  ),
                ),
                sizedBoxWithWidth(40),
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: 32.41,
                    width: 54.59,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: AppColors.white,
                    ),
                    child: Image.asset(
                      "assets/images/americanexpress_logo.png",
                    ),
                  ),
                ),
              ],
            ),
            sizedBoxWithHeight(10),
            Container(
              width: double.infinity,
              color: AppColors.white,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "AED.",
                              style: GoogleFonts.poppins(
                                color: AppColors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: "130",
                              style: GoogleFonts.poppins(
                                color: AppColors.red,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "view details",
                        style: GoogleFonts.poppins(
                          color: AppColors.blue,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CheckoutScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 50.72,
                      width: 181.64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.93),
                        color: AppColors.black,
                      ),
                      child: Center(
                        child: Text(
                          "proceed to payment",
                          style: GoogleFonts.poppins(
                            color: AppColors.white,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
