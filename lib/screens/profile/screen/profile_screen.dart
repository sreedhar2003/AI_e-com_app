import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/profile/controller/profile_controller.dart';
import 'package:new_ecommerce_app/screens/profile/widgets/app_information_card.dart';
import 'package:new_ecommerce_app/screens/profile/widgets/personal_information_card.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileController>();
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
                bottom: 20,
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
                        "Profile",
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
                  Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 88.41,
                          width: 74,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7.2),
                            color: AppColors.mainColor,
                            image: DecorationImage(
                              image: AssetImage(
                                "assets/images/profile_dp.png",
                              ), //change to networkimage
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        sizedBoxWithWidth(10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Vineeth G",
                                  style: GoogleFonts.poppins(
                                    color: AppColors.mainColor,
                                    fontSize: 19.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.edit,
                                    size: 20,
                                    color: AppColors.black,
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxWithHeight(10),
                            Text(
                              "vineeh@gmail.com",
                              style: GoogleFonts.poppins(
                                color: AppColors.black,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Text(
                              "+91 8075166452",
                              style: GoogleFonts.poppins(
                                color: AppColors.black,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.normal,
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
            sizedBoxWithHeight(20),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(60),
                  topLeft: Radius.circular(60),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PersonalInformationCard(
                        ontap: () {},
                        item: "Orders",
                        iconimage: "assets/images/icon_orders.png",
                        circlecolor: AppColors.white,
                      ),
                      sizedBoxWithWidth(20),
                      PersonalInformationCard(
                        ontap: () {},
                        item: "Adresses",
                        iconimage: "assets/images/icon_address.png",
                        circlecolor: AppColors.black,
                      ),
                      sizedBoxWithWidth(20),
                      PersonalInformationCard(
                        ontap: () {},
                        item: "Wishlist",
                        iconimage: "assets/images/icon_wishlist.png",
                        circlecolor: AppColors.white,
                      ),
                    ],
                  ),
                  sizedBoxWithHeight(20),
                  AppInformationCard(
                    item: "returns",
                    iconimage: "assets/images/icon_returns.png",
                    ontap: () {},
                  ),
                  Divider(color: AppColors.white),
                  AppInformationCard(
                    item: "Wishlist",
                    iconimage: "assets/images/whiteicon_wishlist.png",
                    ontap: () {},
                  ),
                  Divider(color: AppColors.white),
                  AppInformationCard(
                    item: "Contact Us",
                    iconimage: "assets/images/icon_contactus.png",
                    ontap: () {},
                  ),
                  sizedBoxWithHeight(30),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      height: 45,
                      width: 238,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/icon_logout.png",
                            height: 18.44,
                            width: 18.44,
                            fit: BoxFit.contain,
                          ),
                          sizedBoxWithWidth(5),
                          Text(
                            "logout",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(110),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
