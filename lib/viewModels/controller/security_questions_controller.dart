import 'package:ez_medrex/data/repository/auth_repository/auth_repository.dart';
import 'package:ez_medrex/model/security_question/security_questions_model.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/global.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/bottom_bar_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecurityQuestionsController extends GetxController {
  final authRepo = AuthRepository();
  SecurityQuestionModel securityQuestions = SecurityQuestionModel(data: []);
  final UserController userController = Get.put(UserController());
  final BottomBarController bottomBarController =
      Get.put(BottomBarController());
  UserPreferences userPreferences = UserPreferences();
  bool loading = false;
  bool submitLoading = false;

  loadingState(bool value) {
    loading = value;
    update();
  }

  submitLoadingState(bool value) {
    submitLoading = value;
    update();
  }

  void getSecurityQuestions({bool isFromProfile = false}) async {
    try {
      loadingState(true);

      String token;
      if (!isFromProfile) {
        token = localToken.value.toString();
      } else {
        token = await userPreferences.getUserToken();
      }

      authRepo
          .getSecurityQuestions(token.toString(), parem: isFromProfile)
          .then((value) {
        if (value["success"] == true) {
          securityQuestions = SecurityQuestionModel.fromJson(value);
          securityQuestions.data?.forEach((questions) {
            questions.textController.text = questions.answer.toString();
          });
          loadingState(false);
        } else {
          loadingState(false);
          Utils.snackBar('Security Questions', value["message"]);
        }
      }).onError((error, stackTrace) {
        loadingState(false);
        Utils.snackBar("Error", error.toString());
      });
    } catch (error) {
      loadingState(false);
      debugPrint(error.toString());
    }
  }

  void updateAnswer() async {
    try {
      submitLoadingState(true);
      String userID = await userPreferences.getUserId();
      Map data = {"userId": userID, "answers": []};

      securityQuestions.data?.forEach(
        (question) => data["answers"].add(
          {"questionId": question.sId, "answer": question.textController.text},
        ),
      );

      userPreferences.getUserToken().then((token) {
        authRepo
            .submitSecurityQuestions(data, token.toString(), "update")
            .then((value) async {
          if (value["success"] == true) {
            Get.close(1);
            Utils.snackBar('Security Questions', value["message"]);
            submitLoadingState(false);
          } else {
            submitLoadingState(false);
            Utils.snackBar('Security Questions', value["message"]);
          }
        }).onError((error, stackTrace) {
          submitLoadingState(false);
          Utils.snackBar("Error", error.toString());
        });
      });
    } catch (error) {
      submitLoadingState(false);
      debugPrint(error.toString());
    }
  }

  void submitAnswer() async {
    try {
      submitLoadingState(true);
      String userID = await userPreferences.getUserId();
      Map data = {"userId": userID, "answers": []};

      securityQuestions.data?.forEach(
        (question) => data["answers"].add(
          {"questionId": question.sId, "answer": question.textController.text},
        ),
      );

      data;
      authRepo
          .submitSecurityQuestions(data, localToken.value.toString(), "create")
          .then((value) async {
        if (value["success"] == true) {
          await userPreferences.saveUserToken(localToken.value.toString());
          bottomBarController.onChange(0);
          Get.to(() => const BottomBarView());
          Utils.snackBar('Security Questions', value["message"]);
          submitLoadingState(false);
        } else {
          submitLoadingState(false);
          Utils.snackBar('Security Questions', value["message"]);
        }
      }).onError((error, stackTrace) {
        submitLoadingState(false);
        Utils.snackBar("Error", error.toString());
      });
    } catch (error) {
      submitLoadingState(false);
      debugPrint(error.toString());
    }
  }
}
