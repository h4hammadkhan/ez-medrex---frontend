import 'package:ez_medrex/model/credentials/credentials_model.dart';
import 'package:ez_medrex/model/user/user_model.dart';
import 'package:ez_medrex/res/app_url/app_url.dart';
import 'package:ez_medrex/res/user_prefrences/user_prefrences_view_model.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/logger.dart';
import 'package:ez_medrex/view/login_view.dart';
import 'package:ez_medrex/view/ticket_view.dart';
import 'package:ez_medrex/viewModels/controller/bottom_bar.controller.dart';
import 'package:ez_medrex/viewModels/controller/credentials/credentials_controller.dart';
import 'package:ez_medrex/viewModels/controller/subscription_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketController extends GetxController {
  final bottomController = Get.put(BottomBarController());
  final userController = Get.put(UserController());
  final UserPreferences userPreferences = UserPreferences();
  final CredsController credsController = Get.put(CredsController());
  final subscriptionController = Get.put(SubscriptionController());

  @override
  void onInit() {
    super.onInit();
    initSocket();
    debugPrint('Socket Initialize');
  }

  late io.Socket socket;
  initSocket() async {
    String userToken = await userPreferences.getUserToken();
    socket = io.io(
      // "${AppUrl.socketUrl}?token=$userToken",
      AppUrl.socketUrl,
      io.OptionBuilder().setTransports(["websocket"]).enableAutoConnect().setQuery({"token": userToken}).enableForceNew().build(),
    );
    socket.onConnect((data) {
      Logger.logInfo("Socket Connection Established", name: "connection");
      connectionListiner();
      emitSetOnline();
      activateStatus();
    });
    socket.onReconnect((data) {
      Logger.logInfo("Reconnection $data", name: "connection");
    });
    socket.onConnectError((data) => Logger.logInfo("Connection Error $data", name: "connection"));
    socket.onDisconnect((data) {
      Logger.logInfo("Connection Disconnected $data", name: "connection");
    });
  }

  connectionListiner() {
    socket.on('expireSubscription', (data) async {
      credsController.isLoading.value = true;
      Logger.logSuccess("connection Data $data", name: "connection");
      userController.setUser(UserModel.fromJson(data));
      if (data["data"].isNotEmpty) {
        credsController.credsModel.value = CredModel.fromJson(data);
        credsController.isLoading.value = false;
      } else {
        credsController.credsModel.value = CredModel();
        credsController.isLoading.value = false;
      }
    });
  }

  activateStatus() {
    socket.on('userDetails-${userController.user.value.user?.sId}', (data) async {
      Logger.logSuccess(data.toString(), name: "connection");
      if (!data["isActivated"]) {
        await subscriptionController.revenueCatLogout();
        await userPreferences.removeStoredCreds();
        userPreferences.clearAllExceptOnboardStateAndRememberMe().then(
          (value) {
            Get.delete<SubscriptionController>();
            Get.offAll(() => const LoginView());
            showInfoPopup(
              context: Get.context!,
              dismissible: false,
              heading: "Account Deactivated",
              title: "Your account is deactivated by the administrator. Please contact support if you believe this is a mistake.",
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
          },
        );
      } else if (data["isDeleted"]) {
        await subscriptionController.revenueCatLogout();
        await userPreferences.removeStoredCreds();
        userPreferences.clearAllExceptOnboardStateAndRememberMe().then(
          (value) {
            Get.delete<SubscriptionController>();
            Get.offAll(() => const LoginView());
            showInfoPopup(
              context: Get.context!,
              dismissible: false,
              heading: "Account Deleted",
              title: "Your account is deleted by the administrator. Please contact support if you believe this is a mistake.",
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
          },
        );
      }
    });
  }

  emitSetOnline() {
    socket.emit('setonline');
  }

  void diposeSocket() {
    socket.disconnect();
    socket.dispose();
  }
}
