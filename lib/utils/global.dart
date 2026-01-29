import 'dart:io';

import 'package:get/get.dart';

RxBool notificationONOFF = false.obs;
RxString localToken = "".obs;
bool isIOS = Platform.isIOS;
String deviceToken = "";
// String initialToken =
//     "ab6410c710c7ce43c36e37084a4b5205b0e1608477336023a8520c9f104398f9";
String initialToken =
    "ab6410c710c7ce43c36e37084a4b5205b0e1608477336023a8520c9f104398f9";
