import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/fonts/app_fonts.dart';
import 'package:ez_medrex/res/widgets/custom_button.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/viewModels/controller/security_questions_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class CreateAndEditSecurityQuestionsView extends StatefulWidget {
  final bool fromProfileView;
  const CreateAndEditSecurityQuestionsView(
      {super.key, this.fromProfileView = false});

  @override
  State<CreateAndEditSecurityQuestionsView> createState() =>
      _CreateAndEditSecurityQuestionsViewState();
}

class _CreateAndEditSecurityQuestionsViewState
    extends State<CreateAndEditSecurityQuestionsView> {
  final SecurityQuestionsController securityQuestionsController =
      Get.put(SecurityQuestionsController());

  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      bool peram = widget.fromProfileView;
      securityQuestionsController.getSecurityQuestions(isFromProfile: peram);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            Get.close(1);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(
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
        ),
        centerTitle: true,
        title: Text(
          "Security Questions",
          style: AppFonts.lexend(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: const Color(0xff3D3D3D),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: GetBuilder<SecurityQuestionsController>(builder: (controller) {
            return controller.loading
                ? const Center(
                    child: CircularProgressIndicator(
                    color: AppColors.buttonPrimary,
                  ))
                : controller.securityQuestions.data!.isEmpty
                    ? const Center(
                        child: Text("No Data Found"),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          20.verticalSpace,
                          Form(
                            key: _formKey,
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount:
                                    controller.securityQuestions.data?.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${controller.securityQuestions.data![index].question.toString()} ?",
                                        style: AppFonts.headingSmall,
                                      ),
                                      AppInput(
                                        controller: controller.securityQuestions
                                            .data![index].textController,
                                        placeHolder: "Enter your answer",
                                        horizontalMargin: 0,
                                        verticalPadding: 0,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "* Required";
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                          Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: CustomButtom(
                                width: 1.sw,
                                loader: controller.submitLoading,
                                callback: () {
                                  if (_formKey.currentState!.validate()) {
                                    if (widget.fromProfileView) {
                                      controller.updateAnswer();
                                    } else {
                                      // submit ans
                                      controller.submitAnswer();
                                    }
                                  }
                                },
                                buttonText: "Finish",
                              ),
                            ),
                          ),
                          10.verticalSpace,
                        ],
                      );
          }),
        ),
      ),
    );
  }
}
