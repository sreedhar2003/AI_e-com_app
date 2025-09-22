import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';

class PersonalInformationCard extends StatelessWidget {
  final String item;
  final String iconimage;
  final Color circlecolor;
  final ontap;
  const PersonalInformationCard({
    super.key,
    required this.item,
    required this.iconimage,
    required this.circlecolor,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: ontap,
          child: CircleAvatar(
            radius: 35,
            backgroundColor: circlecolor,
            child: Image.asset(
              iconimage,
              height: 30,
              width: 30,
              fit: BoxFit.contain,
            ),
          ),
        ),
        sizedBoxWithHeight(5),
        Text(
          item,
          style: GoogleFonts.poppins(
            color: AppColors.white,
            fontSize: 13.sp,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
