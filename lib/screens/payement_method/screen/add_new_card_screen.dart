import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce_app/helpers/appcolors.dart';
import 'package:new_ecommerce_app/helpers/screen_config.dart';
import 'package:new_ecommerce_app/helpers/size_extensions.dart';
import 'package:new_ecommerce_app/helpers/sizedbox.dart';
import 'package:new_ecommerce_app/screens/payement_method/controller/payement_method_controller.dart';
import 'package:provider/provider.dart';

class AddNewCardScreen extends StatefulWidget {
  const AddNewCardScreen({super.key});

  @override
  State<AddNewCardScreen> createState() => _AddNewCardScreenState();
}

class _AddNewCardScreenState extends State<AddNewCardScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PayementMethodController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: AppBar(
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            leading: Padding(
              padding: const EdgeInsets.only(left: 10, top: 5, bottom: 5),
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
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
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 15,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ),
            ),
            actions: [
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
              sizedBoxWithWidth(20),
            ],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              "Add New Card",
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontSize: 23.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: provider.cards.length,
              itemBuilder: (context, index) {
                return Slidable(
                  key: ValueKey(index),
                  // Slide from right side
                  endActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    extentRatio: 0.2, // adjust width
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              provider.editCard(index);
                            },
                            child: Container(
                              height: 46,
                              width: 46,

                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(11.96),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.edit_outlined,
                                color: AppColors.black,
                              ),
                            ),
                          ),
                          sizedBoxWithHeight(10),
                          InkWell(
                            onTap: () {
                              provider.deleteCard(index);
                            },
                            child: Container(
                              height: 46,
                              width: 46,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(11.96),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.delete_outline,
                                color: AppColors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  child: Container(
                    height: 99,
                    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(13),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.grey.withOpacity(0.4),
                          spreadRadius: 0,
                          blurRadius: 8,
                          offset: Offset(2, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            provider.selectCard(index);
                          },
                          child: Icon(
                            provider.selectedCardIndex == index
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: provider.selectedCardIndex == index
                                ? Colors.green
                                : Colors.grey,
                            size: 23,
                          ),
                        ),
                        sizedBoxWithWidth(10),
                        Image.asset(
                          provider.cards[index]["logo"]!,
                          height: 30,
                          width: 40,
                        ),
                        sizedBoxWithWidth(10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              provider.cards[index]["type"]!,
                              style: GoogleFonts.poppins(
                                color: AppColors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Text(
                              provider.cards[index]["number"]!,
                              style: GoogleFonts.poppins(
                                color: AppColors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          sizedBoxWithHeight(30),
          Align(
            alignment: Alignment.center,
            child: InkWell(
              onTap: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Add new card tapped")));
              },
              child: Container(
                height: 51.46,
                width: 263,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9.8),
                  color: AppColors.mainColor,
                ),
                child: Center(
                  child: Text(
                    "+ ADD NEW CARD",
                    style: GoogleFonts.poppins(
                      color: AppColors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          sizedBoxWithHeight(20),
          Align(
            alignment: Alignment.center,
            child: InkWell(
              onTap: provider.selectedCardIndex != null
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Continue with card")),
                      );
                      Navigator.pop(context);
                    }
                  : null,
              child: Container(
                height: 51.46,
                width: 263,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9.8),
                  color: AppColors.black,
                ),
                child: Center(
                  child: Text(
                    "CONTINUE",
                    style: GoogleFonts.poppins(
                      color: AppColors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          sizedBoxWithHeight(20),
        ],
      ),
    );
  }
}
