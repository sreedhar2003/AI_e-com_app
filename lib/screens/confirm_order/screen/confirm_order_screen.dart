import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/confirm_order/controller/confirm_order_controller.dart';
import 'package:provider/provider.dart';

class ConfirmOrderScreen extends StatefulWidget {
  const ConfirmOrderScreen({super.key});

  @override
  State<ConfirmOrderScreen> createState() => _ConfirmOrderScreenState();
}

class _ConfirmOrderScreenState extends State<ConfirmOrderScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConfirmOrderController>();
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
          "Confirm Order",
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
              width: double.infinity,
              color: AppColors.white,
              padding: EdgeInsets.only(
                right: 10,
                left: 20,
                top: 10,
                bottom: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 10),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/coupon_logo.png",
                          height: 15,
                          width: 15,
                          fit: BoxFit.contain,
                        ),
                        sizedBoxWithWidth(10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "coupon applied ",
                                    style: GoogleFonts.poppins(
                                      color: AppColors.grey,
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "TRYNEW",
                                    style: GoogleFonts.poppins(
                                      color: AppColors.black,
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "saved ₹60",
                              style: GoogleFonts.poppins(
                                color: AppColors.green,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "Remove",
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
                  Divider(color: AppColors.mainColor),
                  sizedBoxWithHeight(10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "order Summary (3 items)",
                      style: GoogleFonts.poppins(
                        color: AppColors.black,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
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
                  ),
                ],
              ),
            ),
            sizedBoxWithHeight(20),
            Container(
              width: double.infinity,

              padding: EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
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
                          "Delivering to",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 40),
                    child: Text(
                      "Home- Bur Dubai, 1101, UAE",
                      style: GoogleFonts.poppins(
                        color: AppColors.red,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(10),
                  Divider(color: AppColors.grey),
                  sizedBoxWithHeight(10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/icon_payement.png",
                          height: 13,
                          width: 15,
                          fit: BoxFit.contain,
                        ),
                        sizedBoxWithWidth(5),
                        Text(
                          "Payment Method",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5, right: 20),
                    child: Row(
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
                          "Tabby, ( Pay in 4, No interest, no fees )",
                          style: GoogleFonts.poppins(
                            color: AppColors.red,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "AED ",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "135.5",
                          style: GoogleFonts.poppins(
                            color: AppColors.red,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "By placing this order you agree to our ",
                            style: GoogleFonts.poppins(
                              color: AppColors.grey,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          TextSpan(
                            text: "Terms and Conditions",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(20),
                  Align(
                    alignment: Alignment.center,
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        height: 51.46,
                        width: 263,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9.8),
                          color: AppColors.black,
                        ),
                        child: Center(
                          child: Text(
                            "CONFIRM ORDER",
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
                  sizedBoxWithHeight(50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
