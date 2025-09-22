import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';

class CartProductCard extends StatelessWidget {
  final String productname;
  final String brand;
  final String productimage;
  final double aed;
  final double offerpercentage;
  final orderontap;
  final quantity;
  final addfunction;
  final lessfunction;
  const CartProductCard({
    super.key,
    required this.productname,
    required this.offerpercentage,
    required this.brand,
    required this.productimage,
    required this.aed,
    required this.orderontap,
    required this.addfunction,
    required this.lessfunction,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9.91),
        color: AppColors.white,
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
            child: Row(
              children: [
                Container(
                  height: 93.12,
                  width: 118.87,
                  decoration: BoxDecoration(
                    color: AppColors.textfieldcolor,
                    borderRadius: BorderRadius.circular(5.94),
                  ),
                  child: Center(
                    child: Image.asset(
                      productimage,
                      height: 81.22,
                      width: 63.77,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                sizedBoxWithWidth(10),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productname,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      sizedBoxWithHeight(5),
                      Text(
                        "Brand : $brand",
                        style: GoogleFonts.poppins(
                          color: AppColors.grey,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      sizedBoxWithHeight(5),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "AED. ${aed} ",
                              style: GoogleFonts.poppins(
                                color: AppColors.mainColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: "₹1800",
                              style: GoogleFonts.poppins(
                                color: AppColors.grey,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            TextSpan(
                              text: "(${offerpercentage}% off)",
                              style: GoogleFonts.poppins(
                                color: AppColors.orange,
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          sizedBoxWithHeight(5),
          Divider(color: AppColors.grey),
          sizedBoxWithHeight(5),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
            child: Row(
              children: [
                Text(
                  "Qty",
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                sizedBoxWithWidth(10),
                InkWell(
                  onTap: () => lessfunction,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: AppColors.textfieldcolor,
                    child: Icon(Icons.remove, size: 10, color: AppColors.black),
                  ),
                ),
                sizedBoxWithWidth(5),
                Container(
                  height: 24.81,
                  width: 24.81,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7.99),
                    border: Border.all(color: AppColors.mainColor),
                    color: AppColors.white,
                  ),
                  child: Center(
                    child: Text(
                      "$quantity",
                      style: GoogleFonts.poppins(
                        color: AppColors.mainColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ),
                sizedBoxWithWidth(5),
                InkWell(
                  onTap: addfunction,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: AppColors.black,
                    child: Icon(Icons.add, size: 10, color: AppColors.white),
                  ),
                ),
                const Spacer(),
                IconButton(onPressed: () {}, icon: Icon(Icons.delete_outline)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
