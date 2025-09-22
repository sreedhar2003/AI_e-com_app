import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/confirm_order/screen/confirm_order_screen.dart';
import 'package:new_ecommerce_app/screens/payement_method/controller/payement_method_controller.dart';
import 'package:new_ecommerce_app/screens/payement_method/screen/add_new_card_screen.dart';
import 'package:provider/provider.dart';

class PayementMethodScreen extends StatefulWidget {
  const PayementMethodScreen({super.key});

  @override
  State<PayementMethodScreen> createState() => _PayementMethodScreenState();
}

class _PayementMethodScreenState extends State<PayementMethodScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PayementMethodController>();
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
        centerTitle: true,
        title: Text(
          "Select Payment Method",
          style: GoogleFonts.poppins(
            color: AppColors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                "Delivery Option",
                style: GoogleFonts.poppins(
                  color: AppColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15.6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/address_icon.png",
                            height: 13,
                            width: 15,
                            fit: BoxFit.contain,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "Deliver to:",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Home- Bur Dubai, 1101, UAE",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          Container(
                            height: 32,
                            width: 96,
                            padding: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                              color: AppColors.brown,
                              borderRadius: BorderRadius.circular(12.44),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "Change",
                                  style: GoogleFonts.poppins(
                                    color: AppColors.white,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  height: 32,
                                  width: 28.44,
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12.44),
                                    border: Border.all(color: AppColors.black),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.arrow_drop_down_rounded,
                                      color: AppColors.black,
                                      size: 30,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/correct_circle.png",
                            height: 11.44,
                            width: 11.44,
                            fit: BoxFit.contain,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "Instruction Added",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "Edit",
                              style: GoogleFonts.poppins(
                                color: AppColors.brown,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWithHeight(10),
                    Divider(color: AppColors.grey),
                    sizedBoxWithHeight(10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/returnpolicy_icon.png",
                            height: 13,
                            width: 15,
                            fit: BoxFit.contain,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "Return Policy",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "Orders once placed can't be returned or exchanged",
                              maxLines: 2,
                              style: GoogleFonts.poppins(
                                color: AppColors.black,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: AppColors.black,
                              size: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
            sizedBoxWithHeight(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Select payment method",
                style: GoogleFonts.poppins(
                  color: AppColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: provider.isChecked,
                  onChanged: (value) {
                    setState(() {
                      provider.isChecked = value!;
                    });
                  },
                  shape: CircleBorder(),
                  activeColor: AppColors.mainColor,
                  checkColor: AppColors.white,
                ),
                Text(
                  "Tabby, (Pay in 4, No interest, no fees)",
                  style: GoogleFonts.poppins(
                    color: AppColors.white,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddNewCardScreen()),
                  );
                },
                child: Container(
                  height: 51.46,
                  width: 263,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9.8),
                    color: AppColors.white,
                  ),
                  child: Center(
                    child: Text(
                      "+ ADD NEW CARD",
                      style: GoogleFonts.poppins(
                        color: AppColors.mainColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            sizedBoxWithHeight(20),
            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ConfirmOrderScreen(),
                    ),
                  );
                },
                child: Container(
                  height: 51.46,
                  width: 263,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9.8),
                    color: AppColors.black,
                  ),
                  child: Center(
                    child: Text(
                      "CONTINUE",
                      style: GoogleFonts.poppins(
                        color: AppColors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            sizedBoxWithHeight(20),
          ],
        ),
      ),
    );
  }
}
