import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:travel_claim/models/advance.dart';

class AdvanceDetailController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var isBusy = false.obs;
  var isUpdateBusy = false.obs;

  var advance = Rxn<AdvanceHistory>();
  // final _repository = MygRepository();
  TextEditingController textEditingControllerConfirmRemarks =
      TextEditingController();

  @override
  void onInit() {
    advance(Get.arguments);
    super.onInit();
  }
}
