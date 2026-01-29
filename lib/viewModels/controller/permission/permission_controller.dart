import 'package:ez_medrex/utils/utils.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionController extends GetxController {
  Future<bool> requestPermission({
    bool oepnCamera = false,
  }) async {
    if (oepnCamera) {
      var status = await Permission.camera.status;
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        Utils.snackBar("Permission", "This app requires access to your camera to take pictures or record videos. Please allow access in your device settings.",
            durationsInSeconds: 10);

        return false;
      } else {
        PermissionStatus granted = await Permission.camera.request();
        return granted.isGranted;
      }
    } else {
      var status1 = await Permission.photos.status;
      var status2 = await Permission.storage.status;
      if (status1.isGranted || status2.isGranted) {
        return true;
      } else if (status1.isPermanentlyDenied || status2.isPermanentlyDenied) {
        Utils.snackBar(
            "Permission", "We need access to your photo library to provide the full functionality of picture selection. You can enable access in your settings",
            durationsInSeconds: 10);
        return false;
      } else {
        PermissionStatus granted1 = await Permission.photos.request();
        PermissionStatus granted2 = await Permission.storage.request();

        if (granted1.isGranted == true || granted2.isGranted == true) {
          return true;
        } else {
          return false;
        }
      }
    }
  }
}
