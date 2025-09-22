import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';

class ProductOrderCard extends StatelessWidget {
  final String productname;
  final String brand;
  final String productimage;
  final double aed;
  final orderontap;

  const ProductOrderCard({
    super.key,
    required this.productname,
    required this.brand,
    required this.productimage,
    required this.aed,
    required this.orderontap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: InkWell(
        child: Container(
          child: Row(
            children: [
              Image.asset(
                productimage,
                height: 91,
                width: 58,
                fit: BoxFit.contain,
              ),
              sizedBoxWithWidth(5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productname,
                      style: GoogleFonts.poppins(
                        color: AppColors.white,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    sizedBoxWithHeight(5),
                    Text(
                      "Brand : $brand",
                      style: GoogleFonts.poppins(
                        color: AppColors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    sizedBoxWithHeight(5),
                    Row(
                      children: [
                        Text(
                          "AED. $aed",
                          style: GoogleFonts.poppins(
                            color: AppColors.yellow,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: orderontap,
                          child: Container(
                            height: 31,
                            width: 98,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: AppColors.black,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Order",
                                  style: GoogleFonts.poppins(
                                    color: AppColors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                sizedBoxWithWidth(5),
                                Icon(Icons.add_circle, color: AppColors.white),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
