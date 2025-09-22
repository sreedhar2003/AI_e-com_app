// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:new_ecommerce_app/helpers/appcolors.dart';
// import 'package:new_ecommerce_app/helpers/screen_config.dart';
// import 'package:new_ecommerce_app/helpers/size_extensions.dart';
// import 'package:new_ecommerce_app/helpers/sizedbox.dart';
// import 'package:new_ecommerce_app/screens/store/controller/store_controller.dart';
// import 'package:new_ecommerce_app/screens/store/widgets/information_buttons.dart';
// import 'package:provider/provider.dart';

// class StoreScreen extends StatefulWidget {
//   const StoreScreen({super.key});

//   @override
//   State<StoreScreen> createState() => _StoreScreenState();
// }

// class _StoreScreenState extends State<StoreScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final provider = context.watch<StoreController>();
//     ScreenUtil.getInstance().init(context);
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             /// 🔹 Header
//             Padding(
//               padding: const EdgeInsets.only(
//                 top: 50,
//                 right: 20,
//                 left: 20,
//                 bottom: 30,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       InkWell(
//                         onTap: () {},
//                         child: Container(
//                           height: 50,
//                           width: 50,
//                           decoration: BoxDecoration(
//                             color: AppColors.mainColor,
//                             borderRadius: BorderRadius.circular(13),
//                           ),
//                           child: Image.asset("assets/images/icon_menu.png"),
//                         ),
//                       ),
//                       sizedBoxWithWidth(10),
//                       Text(
//                         "Store",
//                         style: GoogleFonts.poppins(
//                           color: AppColors.black,
//                           fontSize: 19.sp,
//                           fontWeight: FontWeight.normal,
//                         ),
//                       ),
//                       const Spacer(),
//                       InkWell(
//                         onTap: () {},
//                         child: Container(
//                           padding: const EdgeInsets.all(13),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(13),
//                             color: AppColors.white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: AppColors.grey.withOpacity(0.4),
//                                 spreadRadius: 0,
//                                 blurRadius: 8,
//                                 offset: const Offset(2, 4),
//                               ),
//                             ],
//                           ),
//                           child: Image.asset(
//                             "assets/images/notification_icon.png",
//                             height: 16,
//                             width: 17,
//                             fit: BoxFit.contain,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   sizedBoxWithHeight(30),

//                   /// 🔹 Search Box
//                   Center(
//                     child: Container(
//                       height: 40,
//                       width: 263,
//                       decoration: BoxDecoration(
//                         color: AppColors.textfieldcolor,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(
//                             color: AppColors.grey.withOpacity(0.4),
//                             spreadRadius: 0,
//                             blurRadius: 8,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: TextFormField(
//                         controller: provider.searchController,
//                         decoration: InputDecoration(
//                           prefixIcon: InkWell(
//                             onTap: () {},
//                             child: Image.asset("assets/images/icon_search.png"),
//                           ),
//                           hintText: 'Search For Products',
//                           hintStyle: GoogleFonts.poppins(
//                             color: AppColors.black,
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.normal,
//                           ),
//                           filled: true,
//                           fillColor: AppColors.textfieldcolor,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(20),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   sizedBoxWithHeight(20),
//                 ],
//               ),
//             ),

//             /// 🔹 Content with Left Menu
//             Container(
//               width: double.infinity,
//               height: MediaQuery.of(context).size.height * 0.7, // give height
//               decoration: BoxDecoration(
//                 color: AppColors.mainColor,
//                 borderRadius: const BorderRadius.only(
//                   topRight: Radius.circular(60),
//                   topLeft: Radius.circular(60),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   /// LEFT SIDEBAR
//                   Container(
//                     width: 180,
//                     decoration: BoxDecoration(
//                       color: AppColors.plainblack,
//                       borderRadius: const BorderRadius.only(
//                         topLeft: Radius.circular(60),
//                       ),
//                     ),
//                     child: ListView.builder(
//                       padding: EdgeInsets.only(top: 60),
//                       itemCount: provider.categories.length,
//                       itemBuilder: (context, index) {
//                         final item = provider.categories[index];
//                         final bool isSelected =
//                             provider.selectedCategory == item;

//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               provider.selectedCategory = item;
//                             });
//                           },
//                           child: Container(
//                             color: isSelected ? Colors.white : Colors.black,
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 12,
//                               vertical: 14,
//                             ),
//                             child: Row(
//                               children: [
//                                 Image.asset(
//                                   provider.categoriesicon[index],
//                                   height: 14.45,
//                                   width: 13,
//                                   fit: BoxFit.contain,
//                                 ),
//                                 sizedBoxWithWidth(10),
//                                 Expanded(
//                                   child: Text(
//                                     item,
//                                     style: GoogleFonts.poppins(
//                                       color: isSelected
//                                           ? Colors.black
//                                           : Colors.white,
//                                       fontSize: 13.sp,
//                                       fontWeight: isSelected
//                                           ? FontWeight.bold
//                                           : FontWeight.normal,
//                                     ),
//                                   ),
//                                 ),
//                                 if (isSelected)
//                                   const Icon(
//                                     Icons.arrow_forward_ios,
//                                     size: 14,
//                                     color: AppColors.plainblack,
//                                   ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),

//                   /// RIGHT SIDE (placeholder for products etc.)
//                   const Expanded(
//                     child:buildRightSideContent(provider);
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );

//   }

//   Widget buildRightSideContent(StoreController provider) {
//     switch (provider.selectedCategory) {
//       case "Beauty care":
//         return  Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 83,
//                 width: 101,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(17),
//                   color: AppColors.plainblack,
//                   image: DecorationImage(
//                     image: AssetImage(""),
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//               ),
//             ],
//           );
//       case "Sports Nutrition":
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               height: 83,
//               width: 101,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(17),
//                 color: AppColors.plainblack,
//                 image: DecorationImage(
//                   image: AssetImage(""),
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//             sizedBoxWithHeight(5),
//             Container(
//               width: double.infinity,
//               color: AppColors.plainblack,
//               child: Column(
//                 children: [
//                   InformationButtons(information: "", ontap: () {}),
//                   Divider(color: AppColors.textfieldcolor, thickness: 1),
//                   InformationButtons(information: "", ontap: () {}),
//                   Divider(color: AppColors.textfieldcolor, thickness: 1),
//                   InformationButtons(information: "", ontap: () {}),
//                   Divider(color: AppColors.textfieldcolor, thickness: 1),
//                   InformationButtons(information: "", ontap: () {}),
//                   Divider(color: AppColors.textfieldcolor, thickness: 1),
//                   InformationButtons(information: "", ontap: () {}),
//                   Divider(color: AppColors.textfieldcolor, thickness: 1),
//                   InformationButtons(information: "", ontap: () {}),
//                   Divider(color: AppColors.textfieldcolor, thickness: 1),
//                   InformationButtons(information: "", ontap: () {}),
//                 ],
//               ),
//             ),
//           ],
//         );
//       case "Supplements":
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               height: 83,
//               width: 101,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(17),
//                 color: AppColors.plainblack,
//                 image: DecorationImage(
//                   image: AssetImage(""),
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//           ],
//         );
//       case "Home Healthcare":
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               height: 83,
//               width: 101,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(17),
//                 color: AppColors.plainblack,
//                 image: DecorationImage(
//                   image: AssetImage(""),
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//           ],
//         );
//       case "Baby Care":
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               height: 83,
//               width: 101,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(17),
//                 color: AppColors.plainblack,
//                 image: DecorationImage(
//                   image: AssetImage(""),
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//           ],
//         );
//       case "Personal Care":
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               height: 83,
//               width: 101,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(17),
//                 color: AppColors.plainblack,
//                 image: DecorationImage(
//                   image: AssetImage(""),
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//           ],
//         );
//       default:
//         return Padding(
//           padding: const EdgeInsets.all(5),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 83,
//                 width: 101,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(17),
//                   color: AppColors.plainblack,
//                   image: DecorationImage(
//                     image: AssetImage(""),
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//               ),
//               sizedBoxWithHeight(5),
//               Container(
//                 width: double.infinity,
//                 color: AppColors.plainblack,
//                 child: Column(
//                   children: [
//                     InformationButtons(information: "", ontap: () {}),
//                     Divider(color: AppColors.textfieldcolor, thickness: 1),
//                     InformationButtons(information: "", ontap: () {}),
//                     Divider(color: AppColors.textfieldcolor, thickness: 1),
//                     InformationButtons(information: "", ontap: () {}),
//                     Divider(color: AppColors.textfieldcolor, thickness: 1),
//                     InformationButtons(information: "", ontap: () {}),
//                     Divider(color: AppColors.textfieldcolor, thickness: 1),
//                     InformationButtons(information: "", ontap: () {}),
//                     Divider(color: AppColors.textfieldcolor, thickness: 1),
//                     InformationButtons(information: "", ontap: () {}),
//                     Divider(color: AppColors.textfieldcolor, thickness: 1),
//                     InformationButtons(information: "", ontap: () {}),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/store/controller/store_controller.dart';
import 'package:new_ecommerce_app/screens/store/widgets/information_buttons.dart';
import 'package:provider/provider.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StoreController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// 🔹 Header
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
                          child: Image.asset("assets/images/icon_menu.png"),
                        ),
                      ),
                      sizedBoxWithWidth(10),
                      Text(
                        "Store",
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: 19.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.grey.withOpacity(0.4),
                                spreadRadius: 0,
                                blurRadius: 8,
                                offset: const Offset(2, 4),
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
                  sizedBoxWithHeight(30),

                  // Search Box
                  Center(
                    child: Container(
                      height: 40,
                      width: 263,
                      decoration: BoxDecoration(
                        color: AppColors.textfieldcolor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.grey.withOpacity(0.4),
                            spreadRadius: 0,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextFormField(
                        controller: provider.searchController,
                        decoration: InputDecoration(
                          prefixIcon: InkWell(
                            onTap: () {},
                            child: Image.asset("assets/images/icon_search.png"),
                          ),
                          hintText: 'Search For Products',
                          hintStyle: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.normal,
                          ),
                          filled: true,
                          fillColor: AppColors.textfieldcolor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWithHeight(20),
                ],
              ),
            ),

            Container(
              width: double.infinity,
              height: 650,
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(60),
                  topLeft: Radius.circular(60),
                ),
              ),
              child: Row(
                children: [
                  /// LEFT SIDEBAR
                  Container(
                    width: 180,
                    decoration: BoxDecoration(
                      color: AppColors.plainblack,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(60),
                      ),
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 60),
                      itemCount: provider.categories.length,
                      itemBuilder: (context, index) {
                        final item = provider.categories[index];
                        final bool isSelected =
                            provider.selectedCategory == item;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              provider.selectedCategory = item;
                            });
                          },
                          child: Container(
                            color: isSelected ? Colors.white : Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  provider.categoriesicon[index],
                                  height: 14.45,
                                  width: 13,
                                  fit: BoxFit.contain,
                                ),
                                sizedBoxWithWidth(10),
                                Expanded(
                                  child: Text(
                                    item,
                                    style: GoogleFonts.poppins(
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.white,
                                      fontSize: 13.sp,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    size: 14,
                                    color: AppColors.plainblack,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  /// RIGHT SIDE
                  Expanded(child: buildRightSideContent(provider)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRightSideContent(StoreController provider) {
    switch (provider.selectedCategory) {
      case "Beauty care":
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 83,
                width: 101,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: AppColors.plainblack,
                ),
                child: Center(
                  child: Text(
                    "Beauty Care",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              sizedBoxWithHeight(10),
              Text(
                "Beauty Care Products",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );

      case "Sports Nutrition":
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 83,
                width: 101,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: AppColors.plainblack,
                ),
                child: Image.asset("assets/images/sports_image.png"),
              ),
              sizedBoxWithHeight(10),
              // FIXED: Make this scrollable to prevent overflow
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(color: AppColors.plainblack),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Protein Powder",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Pre Workout",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Post Workout",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Energy Drinks",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Amino Acids",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Creatine",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Mass Gainers",
                          ontap: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );

      case "Supplements":
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 83,
                width: 101,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: AppColors.plainblack,
                ),
                child: Image.asset(""),
              ),
              sizedBoxWithHeight(10),
              Text(
                "Health Supplements",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );

      case "Home Healthcare":
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 83,
                width: 101,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: AppColors.plainblack,
                ),
                child: Image.asset(""),
              ),
              sizedBoxWithHeight(10),
              Text(
                "Healthcare Products",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );

      case "Baby Care":
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 83,
                width: 101,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: AppColors.plainblack,
                ),
                child: Image.asset(""),
              ),
              sizedBoxWithHeight(10),
              Text(
                "Baby Care Products",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );

      case "Personal Care":
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 83,
                width: 101,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: AppColors.plainblack,
                ),
                child: Image.asset(""),
              ),
              sizedBoxWithHeight(10),
              Text(
                "Personal Care Items",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );

      default:
        return Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 83,
                width: 101,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: AppColors.plainblack,
                ),
                child: Image.asset("assets/images/sports_image.png"),
              ),
              sizedBoxWithHeight(10),
              // FIXED: Make this scrollable to prevent overflow
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(color: AppColors.plainblack),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Protein Powder",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Pre Workout",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Post Workout",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Energy Drinks",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Amino Acids",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Creatine",
                          ontap: () {},
                        ),
                      ),
                      Divider(color: AppColors.textfieldcolor, thickness: 1),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: InformationButtons(
                          information: "Mass Gainers",
                          ontap: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }
}
