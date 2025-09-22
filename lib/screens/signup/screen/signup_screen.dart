import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/signin/screen/signin_screen.dart';
import 'package:new_ecommerce_app/screens/signup/controller/signup_controller.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SignupController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 60, right: 20),
                      child: Text(
                        "Sign Up",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 19.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(
                        top: 80,
                        left: 40,
                        right: 40,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "First Name",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          Container(
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.grey.withOpacity(0.4),
                                  spreadRadius: 0,
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: provider.firstnameController,
                              decoration: InputDecoration(
                                //  hintText: 'Enter here',
                                filled: true,
                                fillColor: AppColors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWithHeight(20),
                          Text(
                            "Last Name",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          Container(
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.grey.withOpacity(0.4),
                                  spreadRadius: 0,
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: provider.lastnameController,
                              decoration: InputDecoration(
                                //  hintText: 'Enter here',
                                filled: true,
                                fillColor: AppColors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWithHeight(20),
                          Text(
                            "Mobile Number",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          Container(
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.grey.withOpacity(0.4),
                                  spreadRadius: 0,
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.black,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        "+91",
                                        style: GoogleFonts.poppins(
                                          color: AppColors.white,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                      sizedBoxWithWidth(5),
                                      Icon(
                                        Icons.keyboard_arrow_down,
                                        color: AppColors.white,
                                        size: 10,
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: TextFormField(
                                    controller: provider.mobilenumberController,
                                    decoration: InputDecoration(
                                      hintText: 'Mobile number',
                                      hintStyle: GoogleFonts.poppins(
                                        color: AppColors.grey,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                      filled: true,
                                      fillColor: AppColors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWithHeight(30),
                          Text(
                            "Password",
                            style: GoogleFonts.poppins(
                              color: AppColors.black,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          Container(
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.grey.withOpacity(0.4),
                                  spreadRadius: 0,
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: provider.passwordController,
                              decoration: InputDecoration(
                                hintText: '********',
                                hintStyle: GoogleFonts.poppins(
                                  color: AppColors.grey,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                                filled: true,
                                fillColor: AppColors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWithHeight(20),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    provider.isChecked = !provider.isChecked;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 200),
                                  width: 14,
                                  height: 15,
                                  decoration: BoxDecoration(
                                    color: provider.isChecked
                                        ? AppColors.mainColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(3),
                                    border: Border.all(
                                      color: provider.isChecked
                                          ? AppColors.mainColor
                                          : AppColors.mainColor,
                                      width: 1,
                                    ),
                                  ),
                                  child: provider.isChecked
                                      ? Icon(
                                          Icons.check,
                                          color: AppColors.white,
                                          size: 10,
                                        )
                                      : null,
                                ),
                              ),
                              sizedBoxWithWidth(10),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'I understood the ',
                                      style: GoogleFonts.poppins(
                                        color: AppColors.black,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'terms & policy. ',
                                      style: GoogleFonts.poppins(
                                        color: AppColors.mainColor,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxWithHeight(30),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              height: 42,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.mainColor,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Center(
                                child: Text(
                                  "Sign Up",
                                  style: GoogleFonts.poppins(
                                    color: AppColors.white,
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWithHeight(20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Have an account ?",
                                style: GoogleFonts.poppins(
                                  color: AppColors.black,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SigninScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "SIGN IN",
                                  style: GoogleFonts.poppins(
                                    color: AppColors.mainColor,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.normal,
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
          ),
          Positioned(
            top: 20,
            right: 0,
            child: Image.asset(
              "assets/images/sign_background.png",
              height: 170,
              width: 130,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: InkWell(
              onTap: () {},
              child: Container(
                padding: EdgeInsets.all(13),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: AppColors.white,
                ),
                child: Image.asset(
                  "assets/images/notification_icon.png",
                  height: 16,
                  width: 17,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
