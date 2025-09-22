import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/response/controller/response_controller.dart';
import 'package:new_ecommerce_app/screens/response/screen/product_detail_screen.dart';
import 'package:new_ecommerce_app/screens/response/widgets/product_card.dart';
import 'package:provider/provider.dart';

class ResponseScreen extends StatefulWidget {
  const ResponseScreen({super.key});

  @override
  State<ResponseScreen> createState() => _ResponseScreenState();
}

class _ResponseScreenState extends State<ResponseScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ResponseController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 50,
                right: 20,
                left: 20,
                bottom: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: AppColors.mainColor,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Image.asset(
                            "assets/images/icon_menu.png",
                            // height: 17,
                            // width: 27,
                            // fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      sizedBoxWithWidth(10),
                      Text(
                        "Response",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 19.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.grey.withOpacity(0.4),
                                spreadRadius: 0,
                                blurRadius: 8,
                                offset: Offset(2, 4),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            "assets/images/notification_icon.png",
                            height: 16,
                            width: 17,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxWithHeight(20),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      height: 33,
                      width: 166,
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                          topLeft: Radius.circular(15),
                          bottomLeft: Radius.circular(60),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Start to Find",
                            style: GoogleFonts.poppins(
                              color: AppColors.white,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          sizedBoxWithWidth(5),
                          Image.asset(
                            "assets/images/icon_startarrow.png",
                            // height: 10,
                            // width: 20,
                            // fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(30),
                  Container(
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.textfieldcolor,
                      borderRadius: BorderRadius.circular(13.5),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.grey.withOpacity(0.4),
                          spreadRadius: 0,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: TextFormField(
                        controller: provider.searchController,
                        decoration: InputDecoration(
                          suffixIcon: InkWell(
                            onTap: () {},
                            child: Image.asset(
                              "assets/images/icon_search.png",
                              // height: 19,
                              // width: 19,
                              // fit: BoxFit.contain,
                            ),
                          ),
                          hintText: 'Search Products',
                          hintStyle: GoogleFonts.poppins(
                            color: AppColors.grey,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.normal,
                          ),
                          filled: true,
                          fillColor: AppColors.textfieldcolor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13.5),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(20),
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/icon_warning.png",
                        height: 12,
                        width: 12,
                        fit: BoxFit.contain,
                      ),
                      sizedBoxWithWidth(2),
                      Expanded(
                        child: Text(
                          "Following are the best supplements to improve immunity.Would you like to make order?",
                          maxLines: 2,
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(60),
                  topLeft: Radius.circular(60),
                ),
              ),
              child: Column(
                children: List.generate(
                  4,
                  (index) => ProductCard(
                    ontap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(
                            productname:
                                "Solgar Sweetest Dream 30’s Vegetable Capsules",
                            aed: 35.5,
                            rating: 4.5,
                            reviews: 35,
                            address: "Home-Bur Dubai, 1101, UAE",
                          ),
                        ),
                      );
                    },
                    productname:
                        "Solgar Sweetest Dreams 30’s Vegetable Capsules ",
                    brand: "Solgar",
                    productimage: "assets/images/product_image.png",
                    aed: 35.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
