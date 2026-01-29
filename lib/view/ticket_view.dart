import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:ez_medrex/res/assets/assets_icons.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/viewModels/controller/ticket_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class TicketView extends StatefulWidget {
  final bool formLogin;
  const TicketView({super.key, this.formLogin = false});

  @override
  State<TicketView> createState() => _TicketViewState();
}

class _TicketViewState extends State<TicketView> {
  final TicketController ticketController = Get.put(TicketController());
  final _formKey = GlobalKey<FormState>();
  final userController = Get.put(UserController());

  @override
  void initState() {
    ticketController.emailEditing.text =
        userController.user.value.user?.email ?? "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          40.verticalSpace,
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              children: [
                20.verticalSpace,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.buttonPrimary),
                        ),
                        child: SvgPicture.asset(
                          "assets/images/Union.svg",
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                    30.horizontalSpace,
                    Center(child: Text("Ticket", style: AppFonts.heading1)),
                  ],
                ),
                12.verticalSpace,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        20.verticalSpace,
                        Text(
                          "Email",
                          style: AppFonts.headingSmall,
                        ),
                        5.verticalSpace,
                        AppInput(
                          placeHolder: "Enter Email",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          controller: ticketController.emailEditing,
                          validator: (value) {
                            if (value == "") {
                              return "* Required";
                            } else if (!value!.contains(RegExp(
                                r'^[a-zA-Z0-9]+([._%#+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$'))) {
                              return "Please enter a valid email";
                            } else {
                              return null;
                            }
                          },
                        ),
                        Text(
                          "Title",
                          style: AppFonts.headingSmall,
                        ),
                        5.verticalSpace,
                        AppInput(
                          placeHolder: "Enter title",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          controller: ticketController.titleEditing,
                          validator: (value) {
                            if (value == "") {
                              return "* Required";
                            } else {
                              return null;
                            }
                          },
                        ),
                        Text(
                          "Description",
                          style: AppFonts.headingSmall,
                        ),
                        5.verticalSpace,
                        AppInput(
                          placeHolder: "Enter description",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          maxLenght: 500,
                          maxLines: 4,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          controller: ticketController.descriptionEditing,
                          validator: (value) {
                            if (value == "") {
                              return "* Required";
                            } else {
                              return null;
                            }
                          },
                        ),
                        Obx(() {
                          return GestureDetector(
                            onTap: () {
                              ticketController.getImages();
                            },
                            child: SizedBox(
                              width: 1.sw,
                              height: 100.h,
                              // color: Colors.red,
                              child: DottedBorder(
                                color: Colors.black,
                                dashPattern: const [6, 7],
                                radius: Radius.circular(15.r),
                                strokeCap: StrokeCap.round,
                                borderType: BorderType.RRect,
                                strokeWidth: 1,
                                child: Container(
                                    width: 1.sw,
                                    height: 100.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15.r),
                                      image: ticketController
                                              .file.value.path.isNotEmpty
                                          ? DecorationImage(
                                              image: FileImage(
                                                File(ticketController
                                                    .file.value.path),
                                              ),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                    ),
                                    alignment: Alignment.center,
                                    child: ticketController
                                            .file.value.path.isEmpty
                                        ? Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                  AssetsIcons.uploadSvg),
                                              Text(
                                                "Upload Media",
                                                style: GoogleFonts.lexend(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],
                                          )
                                        : const SizedBox.shrink()),
                              ),
                            ),
                          );
                        }),
                        25.verticalSpace,
                        Obx(() {
                          return CustomButtom(
                            width: 1.sw,
                            loader: ticketController.loader.value,
                            callback: () {
                              if (_formKey.currentState!.validate()) {
                                ticketController.createTicket(
                                    context, widget.formLogin);
                              }
                            },
                            buttonText: "Submit",
                          );
                        }),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
