import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/model/remember_me/remember_me_model.dart';
import 'package:ez_medrex/model/user/user_model.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/bottom_bar_view.dart';
import 'package:ez_medrex/view/create_and_edit_security_question_view.dart';
import 'package:ez_medrex/view/create_profile_view.dart';
import 'package:ez_medrex/view/forget_password_view.dart';
import 'package:ez_medrex/view/home_view.dart';
import 'package:ez_medrex/view/otp_view.dart';
import 'package:ez_medrex/view/sign_up_view.dart';
import 'package:ez_medrex/view/ticket_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/subscription_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:ez_medrex/viewModels/services/social_auth_service/social_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final _loginRepo = AuthRepository();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController securityAnswerController =
      TextEditingController();
  UserPreferences userPreferences = UserPreferences();
  final userController = Get.put(UserController());
  final BottomBarController bottomBarController =
      Get.put(BottomBarController());

  RxBool loading = false.obs;

  RxBool showPassword = true.obs;
  RxBool isRememberMe = false.obs;
  final _formKey = GlobalKey<FormState>();

  RxBool obscurePassword = true.obs;

  @override
  void onInit() {
    getRemeberMeData();
    super.onInit();
  }

  void obscurePasswordToggle() {
    obscurePassword.value = !obscurePassword.value;
  }

  void getRemeberMeData() async {
    RememberMeModel data = await userPreferences.getRemberMe();
    emailController.text = data.email ?? "";
    passwordController.text = data.password ?? "";
    isRememberMe.value = data.remeber ?? false;
  }

  void rememberMe() async {
    String email = emailController.value.text;
    String password = passwordController.value.text;
    if (email != "" && password != "") {
      await userPreferences.remeberMe(email, password, isRememberMe.value);
    } else {
      await userPreferences.clearRemeberMe();
    }
  }

  void toggleShowPassword() => showPassword.value = !showPassword.value;

  void toggleIsRememberMe() {
    isRememberMe.value = !isRememberMe.value;
    isRememberMe.value ? rememberMe() : userPreferences.clearRemeberMe();
  }

  /// If the isRememberMe checkbox is checked, this function will call the
  /// rememberMe() function to save the login credentials to SharedPreferences.
  /// Otherwise, it does nothing.
  void rememberMeIfToggleOn() {
    if (isRememberMe.value) {
      rememberMe();
    }
  }

  void clearFields() {
    emailController.clear();
    passwordController.clear();
  }

  void navigateToSignUp() {
    Get.to(() => const SignUpView());
  }

  void navigateToForgetPassword() {
    Get.to(() => const ForgetPasswordView());
  }

  void navigateToHome() {
    Get.to(() => const HomeView());
  }

  Future<dynamic> submitAnswer(
      String questionId, String answer, context) async {
    try {
      Utils.spinKitFadingCircle(context: context);
      String userID = await userPreferences.getUserId();
      Map<String, String> data = {
        "questionId": questionId,
        "answer": answer,
        "userId": userID
      };

      final value = await _loginRepo.securityVerification(json.encode(data));

      if (value["success"]) {
        userController.setUser(UserModel.fromJson(value["data"]));
        notificationONOFF.value = value["data"]["user"]["notificationToggle"];
        userPreferences.saveUserToken(value["data"]["token"]);
        userPreferences.saveUserId(value["data"]['user']["_id"]);
        Get.put(SubscriptionController());
        Get.close(1);
        return value;
      } else {
        Get.close(1);
        Utils.snackBar('Security Questions', value["message"]);
        return null;
      }
    } catch (error) {
      Get.close(1);
      Utils.snackBar("Error", error.toString());
      return null;
    }
  }

  void loginApi(BuildContext context) {
    loading.value = true;
    Map data = {
      'email': emailController.text,
      'password': passwordController.text,
      "deviceToken": deviceToken,
    };
    rememberMeIfToggleOn();
    _loginRepo.loginApi(json.encode(data)).then((value) async {
      if (value["success"]) {
        if (!value["data"]['user']['isActivated']) {
          showInfoPopup(
            context: context,
            dismissible: false,
            heading: "Account Deactivated",
            title:
                "Your account is deactivated by the administrator. Please contact support if you believe this is a mistake.",
            primaryButtonTitle: 'Cancel',
            secondaryButtonTitle: "Contact Support",
            primaryOnTap: () {
              Get.close(1);
            },
            secondaryOnTap: () {
              Get.off(() => const TicketView(
                    formLogin: true,
                  ));
            },
          );
        } else {
          userPreferences.saveUserId(value["data"]['user']["_id"]);
          localToken.value = value["data"]["token"];
          if (!value["data"]['user']['isVerified']) {
            // opt screen
            Utils.snackBar('OTP', value["message"].toString());
            Get.to(() => OtpView(
                  userEmail: emailController.text,
                ));
          } else if (!value["data"]['user']['isProfileCompleted']) {
            // create porfile screen
            clearFields();
            Get.to(() => const CreateProfileView());
          } else if (!value["data"]['user']['hasProvidedSecurityQuestion']) {
            Utils.snackBar('Login', value["message"].toString());
            Get.to(() => const CreateAndEditSecurityQuestionsView());
          } else {
            userController.setUser(UserModel.fromJson(value["data"]));
            notificationONOFF.value =
                value["data"]["user"]["notificationToggle"];
            if (context.mounted) {
              askSecurityQuestionPopup(
                key: _formKey,
                validator: (value) {
                  if (value == "") {
                    return "* Required";
                  } else {
                    return null;
                  }
                },
                context: context,
                heading: 'Security Question',
                title: '',
                question: value["data"]["question"]["question"],
                onClose: () {
                  securityAnswerController.text = "";
                  userPreferences.clearAllExceptOnboardStateAndRememberMe();
                  Get.close(1);
                },
                textEditingController: securityAnswerController,
                onSubmit: () async {
                  if (_formKey.currentState!.validate()) {
                    final result = await submitAnswer(
                        value["data"]["question"]["_id"],
                        securityAnswerController.text,
                        context);

                    if (result != null && result["success"]) {
                      clearFields();
                      Get.delete<LoginController>();
                      bottomBarController.onChange(0);
                      Get.to(() => const BottomBarView());
                    } else {
                      // Utils.snackBar(
                      //     "Alert", result?["message"] ?? "Unknown error");
                    }
                  }
                },
              );
            }
          }
        }
      } else {
        debugPrint(value.toString());
        Utils.snackBar('Login', value["message"].toString());
      }
      loading.value = false;
    }).onError((error, stackTrace) {
      loading.value = false;
      debugPrint(error.toString());
      Utils.snackBar("Error", error.toString());
    });
  }

  googleLogin(context) {
    try {
      Utils.spinKitFadingCircle(context: context);
      SocialAuthService().signInWithGoogle().then((user) {
        if (user != null) {
          log(user.toString());
          Map<String, String> reqBody = {
            'access_token': accessToken,
            'device_token': deviceToken,
            'provider': signInMethod,
            'role': "user",
            'platform': Platform.operatingSystem,
          };
          _loginRepo.socialLogin(json.encode(reqBody)).then((value) async {
            if (value["success"]) {
              Get.close(1); //for loader
              userPreferences.saveUserId(value["data"]['user']["_id"]);
              localToken.value = value["data"]["token"];
              if (!value["data"]['user']['isProfileCompleted']) {
                Get.close(1); //for loader
                // create porfile screen
                clearFields();
                userController.setUser(UserModel.fromJson(value["data"]));
                Get.to(() => const CreateProfileView(
                      fromSocilaLogin: true,
                    ));
              } else {
                userController.setUser(UserModel.fromJson(value["data"]));
                notificationONOFF.value =
                    value["data"]["user"]["notificationToggle"];
                if (context.mounted) {
                  askSecurityQuestionPopup(
                    key: _formKey,
                    validator: (value) {
                      if (value == "") {
                        return "* Required";
                      } else {
                        return null;
                      }
                    },
                    context: context,
                    heading: 'Security Question',
                    title: '',
                    question: value["data"]["question"]["question"],
                    onClose: () {
                      securityAnswerController.text = "";
                      userPreferences.clearAllExceptOnboardStateAndRememberMe();
                      Get.close(1);
                    },
                    textEditingController: securityAnswerController,
                    onSubmit: () async {
                      if (_formKey.currentState!.validate()) {
                        final result = await submitAnswer(
                            value["data"]["question"]["_id"],
                            securityAnswerController.text,
                            context);

                        if (result != null && result["success"]) {
                          clearFields();
                          Get.delete<LoginController>();
                          bottomBarController.onChange(0);
                          Get.to(() => const BottomBarView());
                        } else {
                          // Utils.snackBar(
                          //     "Alert", result?["message"] ?? "Unknown error");
                        }
                      }
                    },
                  );
                }
                // await userPreferences.saveUserToken(value["data"]["token"]);

                // userController.setUser(UserModel.fromJson(value["data"]));
                // notificationONOFF.value =
                //     value["data"]["user"]["notificationToggle"];
                // Get.close(1); //for loader
                // clearFields();
                // Get.delete<LoginController>();
                // bottomBarController.onChange(0);
                // Get.to(() => const BottomBarView());
                // if (context.mounted) {
                //   askSecurityQuestionPopup(
                //     key: _formKey,
                //     validator: (value) {
                //       if (value == "") {
                //         return "* Required";
                //       } else {
                //         return null;
                //       }
                //     },
                //     context: context,
                //     heading: 'Security Question',
                //     title:
                //         'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit.',
                //     question: value["data"]["question"]["question"],
                //     onClose: () {
                //       userPreferences.removeAllExceptOnBordingStatus();
                //       Get.close(1);
                //     },
                //     textEditingController: securityAnswerController,
                //     onSubmit: () async {
                //       if (_formKey.currentState!.validate()) {
                //         final result = await submitAnswer(
                //             value["data"]["question"]["_id"],
                //             securityAnswerController.text,
                //             context);

                //         if (result != null && result["success"]) {
                //           clearFields();
                //           Get.delete<LoginController>();
                //           bottomBarController.onChange(0);
                //           Get.to(() => const BottomBarView());
                //         } else {
                //           // Utils.snackBar(
                //           //     "Alert", result?["message"] ?? "Unknown error");
                //         }
                //       }
                //     },
                //   );
                // }
              }
            } else {
              Get.close(1); //for loader
              debugPrint(value.toString());
              Utils.snackBar('Login', value["message"].toString());
            }
          }).onError((error, stackTrace) {
            Get.close(1); //for loader
            debugPrint(error.toString());
            debugPrint(stackTrace.toString());
          });
        } else {
          Get.close(1); //for loader
        }
      }).onError((error, stackTrace) {
        Get.close(1); //for loader
        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      Get.close(1); //for loader
      debugPrint(error.toString());
      throw error.toString();
    }
  }

  appleLogin(context) {
    try {
      Utils.spinKitFadingCircle(context: context);
      SocialAuthService().signInWithApple().then((user) {
        if (user != null) {
          log(user.toString());

          Map<String, String> reqBody = {
            "role": "user",
            "access_token": accessToken,
            "provider": signInMethod,
            "device_token": deviceToken,
          };

          _loginRepo.socialLogin(json.encode(reqBody)).then((value) async {
            if (value["success"]) {
              Get.close(1); //for loader
              userPreferences.saveUserId(value["data"]['user']["_id"]);
              localToken.value = value["data"]["token"];
              if (!value["data"]['user']['isProfileCompleted']) {
                Get.close(1); //for loader
                // create porfile screen
                clearFields();
                userController.setUser(UserModel.fromJson(value["data"]));
                Get.to(() => const CreateProfileView(
                      fromSocilaLogin: true,
                    ));
              } else {
                userController.setUser(UserModel.fromJson(value["data"]));
                notificationONOFF.value =
                    value["data"]["user"]["notificationToggle"];
                if (context.mounted) {
                  askSecurityQuestionPopup(
                    key: _formKey,
                    validator: (value) {
                      if (value == "") {
                        return "* Required";
                      } else {
                        return null;
                      }
                    },
                    context: context,
                    heading: 'Security Question',
                    title: '',
                    question: value["data"]["question"]["question"],
                    onClose: () {
                      securityAnswerController.text = "";
                      userPreferences.clearAllExceptOnboardStateAndRememberMe();
                      Get.close(1);
                    },
                    textEditingController: securityAnswerController,
                    onSubmit: () async {
                      if (_formKey.currentState!.validate()) {
                        final result = await submitAnswer(
                            value["data"]["question"]["_id"],
                            securityAnswerController.text,
                            context);

                        if (result != null && result["success"]) {
                          clearFields();
                          Get.delete<LoginController>();
                          bottomBarController.onChange(0);
                          Get.to(() => const BottomBarView());
                        } else {
                          // Utils.snackBar(
                          //     "Alert", result?["message"] ?? "Unknown error");
                        }
                      }
                    },
                  );
                }
                // await userPreferences.saveUserToken(value["data"]["token"]);

                // userController.setUser(UserModel.fromJson(value["data"]));
                // notificationONOFF.value = value["data"]["user"]["notificationToggle"];
                // Get.close(1); //for loader
                // clearFields();
                // Get.delete<LoginController>();
                // bottomBarController.onChange(0);
                // Get.to(() => const BottomBarView());
                // if (context.mounted) {
                //   askSecurityQuestionPopup(
                //     key: _formKey,
                //     validator: (value) {
                //       if (value == "") {
                //         return "* Required";
                //       } else {
                //         return null;
                //       }
                //     },
                //     context: context,
                //     heading: 'Security Question',
                //     title:
                //         'Lorem ipsum dolor sit amet, consectetur\nadipiscing elit.',
                //     question: value["data"]["question"]["question"],
                //     onClose: () {
                //       userPreferences.removeAllExceptOnBordingStatus();
                //       Get.close(1);
                //     },
                //     textEditingController: securityAnswerController,
                //     onSubmit: () async {
                //       if (_formKey.currentState!.validate()) {
                //         final result = await submitAnswer(
                //             value["data"]["question"]["_id"],
                //             securityAnswerController.text,
                //             context);

                //         if (result != null && result["success"]) {
                //           clearFields();
                //           Get.delete<LoginController>();
                //           bottomBarController.onChange(0);
                //           Get.to(() => const BottomBarView());
                //         } else {
                //           // Utils.snackBar(
                //           //     "Alert", result?["message"] ?? "Unknown error");
                //         }
                //       }
                //     },
                //   );
                // }
              }
            } else {
              Get.close(1); //for loader
              debugPrint(value.toString());
              Utils.snackBar('Login', value["message"].toString());
            }
          }).onError((error, stackTrace) {
            Get.close(1); //for loader
            debugPrint(error.toString());
            debugPrint(stackTrace.toString());
          });
        }
      }).onError((error, stackTrace) {
        Get.close(1); //for loader
        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      Get.close(1); //for loader
      debugPrint(error.toString());
      throw error.toString();
    }
  }
}
