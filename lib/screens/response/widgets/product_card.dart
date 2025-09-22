import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/response/controller/response_controller.dart';
import 'package:provider/provider.dart';

class ProductCard extends StatelessWidget {
  final String productname;
  final String brand;
  final String productimage;
  final double aed;
  final ontap;

  const ProductCard({
    super.key,
    required this.productname,
    required this.brand,
    required this.productimage,
    required this.aed,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ResponseController>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: InkWell(
        onTap: ontap,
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
                          onTap: () => controller.decreaseQuantity(),
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: AppColors.white,
                            child: Icon(Icons.remove, color: AppColors.black),
                          ),
                        ),
                        sizedBoxWithWidth(5),
                        Container(
                          height: 29.59,
                          width: 29.59,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7.99),
                            color: AppColors.black,
                          ),
                          child: Center(
                            child: Text(
                              "${controller.quantity}",
                              style: GoogleFonts.poppins(
                                color: AppColors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                        sizedBoxWithWidth(5),
                        InkWell(
                          onTap: () => controller.increaseQuantity(),
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: AppColors.white,
                            child: Icon(Icons.add, color: AppColors.black),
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
