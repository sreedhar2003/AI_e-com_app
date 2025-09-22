import 'dart:ui';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/response/controller/response_controller.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productname;
  final dynamic aed;
  final dynamic rating;
  final dynamic reviews;
  final String address;
  const ProductDetailScreen({
    super.key,
    required this.productname,
    required this.aed,
    required this.rating,
    required this.reviews,
    required this.address,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final CarouselSliderController slidercontroller = CarouselSliderController();
  int activeIndex = 0;

  final List<String> images = [
    "assets/images/image_product.png",
    "assets/images/image_product.png",
    "assets/images/image_product.png",
    "assets/images/image_product.png",
  ];
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ResponseController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          Container(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 50, right: 20, left: 20),
                  child: Row(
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
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 200),
                  child: Container(
                    height: 555,
                    width: double.infinity,
                    padding: EdgeInsets.only(right: 20, left: 20, top: 80),
                    decoration: BoxDecoration(
                      color: AppColors.mainColor,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(60),
                        topLeft: Radius.circular(60),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.productname,
                                  maxLines: 2,
                                  style: GoogleFonts.poppins(
                                    color: AppColors.white,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              sizedBoxWithWidth(10),
                              Column(
                                children: [
                                  Text(
                                    "AED. ${widget.aed}",
                                    style: GoogleFonts.poppins(
                                      color: AppColors.yellow,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "( VAT, Incl. )",
                                    style: GoogleFonts.poppins(
                                      color: AppColors.white,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          sizedBoxWithHeight(20),
                          Row(
                            children: [
                              Icon(
                                Icons.star_rate_rounded,
                                color: AppColors.yellow,
                                size: 20,
                              ),
                              sizedBoxWithWidth(5),
                              Text(
                                "${widget.rating}/5",
                                style: GoogleFonts.poppins(
                                  color: AppColors.yellow,
                                  fontSize: 19.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                              sizedBoxWithWidth(5),
                              Text(
                                "(${widget.reviews} Reviews)",
                                style: GoogleFonts.poppins(
                                  color: AppColors.yellow,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          sizedBoxWithHeight(30),
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Deliver to:",
                                    style: GoogleFonts.poppins(
                                      color: AppColors.white,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.normal,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.white,
                                      decorationThickness: 1,
                                    ),
                                  ),
                                  Text(
                                    widget.address,
                                    style: GoogleFonts.poppins(
                                      color: AppColors.white,
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Container(
                                height: 32,
                                width: 96,
                                padding: EdgeInsets.only(left: 10),
                                decoration: BoxDecoration(
                                  color: AppColors.black,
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
                                        borderRadius: BorderRadius.circular(
                                          12.44,
                                        ),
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
                          sizedBoxWithHeight(30),
                          Text(
                            "Overview:",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _buildBulletPoint(
                            "Strengthen's Body's Defense Mechanism",
                          ),
                          _buildBulletPoint("Rich source of Antioxidant"),
                          _buildBulletPoint(
                            "Helps reduce the duration & severity of symptoms from colds & flu",
                          ),
                          _buildBulletPoint("Raspberry Flavor"),

                          sizedBoxWithHeight(30),

                          // Details Section
                          Text(
                            "Details:",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.white,
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          _buildBulletPoint(
                            "Strengthen's Body's Defense Mechanism",
                          ),
                          _buildBulletPoint("Rich source of Antioxidant"),
                          _buildBulletPoint(
                            "Helps reduce the duration & severity of symptoms from colds & flu",
                          ),
                          _buildBulletPoint("Raspberry Flavor"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 110,
            left: 70,
            right: 70,
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(26),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 40),
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // Left arrow
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              color: AppColors.plainblack,
                            ),
                            onPressed: () => slidercontroller.previousPage(),
                          ),

                          SizedBox(
                            height: 200,
                            width: 120,
                            child: CarouselSlider.builder(
                              carouselController: slidercontroller,
                              itemCount: images.length,
                              itemBuilder: (context, index, realIndex) {
                                return Container(
                                  height: 250,
                                  // width: 300,
                                  width:
                                      MediaQuery.of(context).size.width * 0.9,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(images[index]),
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                );
                              },
                              options: CarouselOptions(
                                height: 250,
                                enlargeCenterPage: true,
                                viewportFraction: 3.5,

                                onPageChanged: (index, reason) {
                                  setState(() => activeIndex = index);
                                },
                              ),
                            ),
                          ),

                          // Right arrow
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_forward_ios,
                              color: AppColors.plainblack,
                            ),
                            onPressed: () => slidercontroller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxWithHeight(20),
                      // Dots Indicator
                      AnimatedSmoothIndicator(
                        activeIndex: activeIndex,
                        count: images.length,
                        effect: const WormEffect(
                          activeDotColor: AppColors.yellow,
                          dotColor: AppColors.white,
                          dotHeight: 5,
                          dotWidth: 5,
                          type: WormType.thinUnderground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 15, color: Colors.white)),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w300,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
