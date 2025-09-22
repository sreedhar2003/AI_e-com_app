import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';

class InformationButtons extends StatelessWidget {
  final String information;
  final ontap;
  const InformationButtons({
    super.key,
    required this.information,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);
    return InkWell(
      onTap: ontap,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Row(
          children: [
            Text(
              information,
              style: GoogleFonts.poppins(
                color: AppColors.white,
                fontSize: 12.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.white,
              size: 10,
            ),
          ],
        ),
      ),
    );
  }
}
