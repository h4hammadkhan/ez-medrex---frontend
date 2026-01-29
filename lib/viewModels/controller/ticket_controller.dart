import 'package:ez_medrex/data/repository/ticket_repository/ticket_repository.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/utils.dart';
import 'package:ez_medrex/view/bottom_bar_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/permission/permission_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class TicketController extends GetxController {
  final _ticketRepo = TicketRepository();
  UserPreferences userPreferences = UserPreferences();
  final permissionController = Get.put(PermissionController());

  final BottomBarController bottomBarController =
      Get.put(BottomBarController());

  final TextEditingController emailEditing = TextEditingController();
  final TextEditingController titleEditing = TextEditingController();
  final TextEditingController descriptionEditing = TextEditingController();

  RxBool loader = false.obs;

  final ImagePicker imagePicker = ImagePicker();
  Rx<XFile> file = XFile("").obs;

  void getImages({bool oepnCamera = false}) async {
    bool status =
        await permissionController.requestPermission(oepnCamera: oepnCamera);
    if (status) {
      final XFile? selectedImage = await imagePicker.pickImage(
        source: oepnCamera ? ImageSource.camera : ImageSource.gallery,
      );
      if (selectedImage != null) {
        file.value = XFile(selectedImage.path);
      }
    }
  }

  void createTicket(BuildContext context, bool isFromLogin) {
    loader.value = true;
    Map data = {
      "email": emailEditing.text,
      "title": titleEditing.text,
      "description": descriptionEditing.text,
    };

    _ticketRepo.createTicket(data, file.value).then((value) async {
      if (value["success"]) {
        if (context.mounted) {
          showSuccessPopup(
            context: context,
            heading: "Submitted",
            title: 'Your ticket has been submitted',
            buttonTitle: isFromLogin ? "Okay" : "Back To Home",
            onTap: () {
              if (isFromLogin) {
                Get.close(2);
              } else {
                bottomBarController.onChange(0);
                Get.offUntil(
                  GetPageRoute(
                    page: () {
                      return const BottomBarView();
                    },
                  ),
                  (route) => route.settings.name == "/bottombarview",
                );
              }
            },
          );
        }
      } else {
        debugPrint(value.toString());
        Utils.snackBar('Password', value["message"].toString());
      }
      loader.value = false;
    }).onError((error, stackTrace) {
      loader.value = false;
      debugPrint(error.toString());
      Utils.snackBar("Error", error.toString());
    });
  }
}
