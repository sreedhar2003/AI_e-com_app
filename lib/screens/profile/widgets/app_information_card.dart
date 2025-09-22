import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';

class AppInformationCard extends StatelessWidget {
  final String item;
  final String iconimage;
  final ontap;
  const AppInformationCard({
    super.key,
    required this.item,
    required this.iconimage,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: InkWell(
        onTap: ontap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconimage, height: 20, width: 20, fit: BoxFit.contain),
            sizedBoxWithWidth(5),
            Text(
              item,
              style: GoogleFonts.poppins(
                color: AppColors.white,
                fontSize: 13.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 10,
              color: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}
