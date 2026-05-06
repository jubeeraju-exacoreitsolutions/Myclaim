import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:travel_claim/utils/app_exception.dart';
import 'package:travel_claim/views/components/app_dialog.dart';
import 'package:travel_claim/modules/login/controllers/auth_controller.dart';
import 'package:travel_claim/modules/splash/controllers/update_controller.dart';

class SplashController extends GetxController {
  var isBusy = false.obs;
  late final noNetwork = false.obs;
  @override
  void onInit() {
    gotoHomePage();
    super.onInit();
  }

  void gotoHomePage() async {
    await Future.delayed(const Duration(milliseconds: 2000))
        .then((value) async {
      try {
        Get.find<AuthController>().gotoLandingPage();
      } on FetchDataException catch (e) {
        debugPrint('splash error');
        debugPrint(e.toString());
        noNetwork(true);
        gotoHomePage();
      } catch (_) {
        if (_ is UnauthorisedException) {
          Get.find<AuthController>().logout();
          AppDialog.showToast("Session expired! Login Again.");
        }
        debugPrint('splash error');
        debugPrint(_.toString());
      }
    });
  }
}
