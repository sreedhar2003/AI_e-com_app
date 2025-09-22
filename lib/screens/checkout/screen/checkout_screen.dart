import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/checkout/controller/checkout_controller.dart';
import 'package:new_ecommerce_app/screens/payement_method/controller/payement_method_controller.dart';
import 'package:new_ecommerce_app/screens/payement_method/screen/payement_method_screen.dart';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CheckoutController>();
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
          "Checkout",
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
                            onPressed: () => showDeliveryBottomSheet(context),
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
                          builder: (context) => PayementMethodScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 50.72,
                      width: 203.64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.93),
                        color: AppColors.black,
                      ),
                      child: Center(
                        child: Text(
                          "Select Payment Method",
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

  void showDeliveryBottomSheet(BuildContext context) {
    final provider = Provider.of<CheckoutController>(context, listen: false);
    ScreenUtil.getInstance().init(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Close button
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.grey,
                        ),
                        padding: EdgeInsets.all(10),
                        child: Icon(
                          Icons.close,
                          size: 20,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(20),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.textfieldcolor,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title & Address
                        Text(
                          "Instructions for delivery",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: 17.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        sizedBoxWithHeight(5),
                        Text(
                          "Home - Bur Dubai, 1101, UAE",
                          style: GoogleFonts.poppins(
                            color: AppColors.grey,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),

                        sizedBoxWithHeight(10),

                        Container(
                          height: 55,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: AppColors.green,
                                  ),
                                  sizedBoxWithWidth(5),
                                  Text(
                                    "Instruction Added",
                                    style: GoogleFonts.poppins(
                                      color: AppColors.black,
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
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

                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: AppColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),

                        sizedBoxWithHeight(20),

                        // Instructions List
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: List.generate(
                              provider.instructions.length,
                              (index) {
                                return Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setModalState(() {
                                          provider.selectInstruction(index);
                                        });
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 10,
                                        ),
                                        child: Row(
                                          children: [
                                            // Left icon
                                            Icon(
                                              index == 0
                                                  ? Icons.door_front_door
                                                  : index == 1
                                                  ? Icons.security
                                                  : index == 2
                                                  ? Icons.phone_disabled
                                                  : Icons.notifications_off,
                                              color: Colors.black87,
                                            ),
                                            SizedBox(width: 12),

                                            // Text
                                            Expanded(
                                              child: Text(
                                                provider.instructions[index],
                                                style: GoogleFonts.poppins(
                                                  color: AppColors.black,
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                              ),
                                            ),

                                            // Custom checkbox
                                            Container(
                                              width: 22,
                                              height: 22,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: AppColors.green,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                                color:
                                                    provider.selectedIndex ==
                                                        index
                                                    ? AppColors.green
                                                    : AppColors.transparent,
                                              ),
                                              child:
                                                  provider.selectedIndex ==
                                                      index
                                                  ? Icon(
                                                      Icons.check,
                                                      size: 16,
                                                      color: AppColors.white,
                                                    )
                                                  : null,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Divider (skip last row)
                                    if (index !=
                                        provider.instructions.length - 1)
                                      Divider(
                                        height: 1,
                                        color: Colors.grey.shade300,
                                      ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),

                        sizedBoxWithHeight(30),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
